#!/usr/bin/env bash
# Subida da demonstração pública (Render, instância gratuita única) —
# desenho das correções L1/L3 da auditoria de documentação (23/12/2026):
#
# 1. PORTA PRIMEIRO: Puma (web) e Sidekiq (fila) sobem imediatamente,
#    como filhos supervisionados deste script. O /health é raso (não
#    toca banco nem Redis — HealthChecksController conferido na
#    auditoria), então a porta abre em segundos, sem esperar
#    preparação nenhuma. Antes, TODA partida (deploy, restart, wake
#    de hibernação) pagava db:prepare + seed + relatório/PDF em série
#    antes de o Puma existir.
# 2. SETUP PÓS-BOOT: db:prepare + bin/demo_setup.rb rodam DEPOIS, em
#    paralelo com o serviço no ar, num subshell próprio. Os dois são
#    idempotentes (o demo_setup confere antes de criar — medido em
#    toda a saga de deploys). O desfecho fica gravado em
#    tmp/demo-setup-status.txt ("rodando" → "ok" ou "falhou:<etapa>")
#    e nomeado no log; falha do setup NÃO derruba quem já está
#    servindo — fica nomeada e o próximo boot tenta de novo. A
#    inicialização oficial de instância nova é o initialDeployHook do
#    render.yaml (uma vez, após o primeiro deploy com sucesso — spec
#    do Blueprint); este pós-boot é a rede idempotente de todo boot, e
#    é ele que cobre migration nova em deploy seguinte.
# 3. SUPERVISÃO HONESTA: este script NÃO termina em exec — ele É o
#    supervisor. Se o Puma ou o Sidekiq morrer, o script derruba o
#    outro, registra o motivo e sai com código de falha: o Render
#    reinicia o serviço e a morte fica no log. Fila morta em silêncio
#    atrás de um serviço "Live" é a falha que a L1 nomeia. (O desenho
#    anterior terminava em `exec bundle exec puma` com um
#    `trap ... EXIT` sobre o Sidekiq: código morto duas vezes — o
#    exec substituía o bash, então o trap nunca disparava, e ninguém
#    vigiava o worker.)
# 4. DESLIGAMENTO: o SIGTERM do Render chega neste script (ele é o
#    processo do dockerCommand); o trap repassa TERM pros dois filhos
#    e espera os dois saírem — desligamento gracioso dos dois lados,
#    dentro do maxShutdownDelaySeconds (default 30 da spec).
#
# Sem `set -e` de propósito: com filhos supervisionados, cada falha é
# tratada no seu ponto; um set -e mataria o supervisor no meio da
# limpeza por qualquer sonda não-zero. Fora da demo, o Dockerfile
# segue subindo só o Puma, como sempre.
cd "$(dirname "$0")/.." || exit 1

# A partida garante o diretório que ela mesma usa: a imagem não traz
# tmp/pids (o tmp/ não é versionado) e o Puma, chamado direto pelo
# config/puma.demo.rb — sem passar por `rails server`, que é quem
# criaria o diretório —, morre ao gravar o pidfile
# tmp/pids/demo-server.pid. Medido no Render, deploy
# dep-dclkfcbncjis73b3rtbg (23/12/2026): "No such file or directory
# @ rb_sysopen - tmp/pids/demo-server.pid" (puma/launcher.rb).
mkdir -p tmp/pids

echo "[demo-start] subindo Puma (web) e Sidekiq (fila) — a porta abre antes do setup"
bundle exec sidekiq -c "${SIDEKIQ_CONCURRENCY:-2}" &
sidekiq_pid=$!
bundle exec puma -C config/puma.demo.rb &
puma_pid=$!

# Setup pós-boot (paralelo à porta — item 2 do desenho, no topo).
(
  echo "rodando" > tmp/demo-setup-status.txt
  if ! bundle exec rails db:prepare; then
    echo "falhou:db-prepare" > tmp/demo-setup-status.txt
    echo "[demo-start] ERRO: db:prepare do setup pós-boot falhou — a demo pode estar sem o banco preparado; o serviço segue de pé e o próximo boot tenta de novo" >&2
    exit 0
  fi
  if ! bundle exec rails runner bin/demo_setup.rb; then
    echo "falhou:demo-setup" > tmp/demo-setup-status.txt
    echo "[demo-start] ERRO: demo_setup do setup pós-boot falhou — a demo pode estar sem os dados de demonstração; o serviço segue de pé e o próximo boot tenta de novo" >&2
    exit 0
  fi
  echo "ok" > tmp/demo-setup-status.txt
  echo "[demo-start] setup pós-boot concluído (banco preparado + dados da demo)"
) &

encerrando=0
desligar() {
  [ "$encerrando" = "1" ] && return
  encerrando=1
  kill -TERM "$sidekiq_pid" "$puma_pid" 2>/dev/null || true
  # Espera os dois saírem (teto de ~25 s, dentro do default de 30 do
  # Render); quem não sair recebe KILL.
  for _ in $(seq 1 25); do
    kill -0 "$puma_pid" 2>/dev/null || kill -0 "$sidekiq_pid" 2>/dev/null || break
    sleep 1
  done
  kill -KILL "$sidekiq_pid" "$puma_pid" 2>/dev/null || true
  wait "$sidekiq_pid" "$puma_pid" 2>/dev/null || true
}
trap 'echo "[demo-start] sinal de desligamento recebido — encerrando Puma e Sidekiq"; desligar; exit 0' TERM INT

# Supervisão: o primeiro filho essencial que morrer derruba o serviço.
while kill -0 "$puma_pid" 2>/dev/null && kill -0 "$sidekiq_pid" 2>/dev/null; do
  sleep 2
done

if ! kill -0 "$puma_pid" 2>/dev/null; then
  wait "$puma_pid" 2>/dev/null
  codigo=$?
  echo "[demo-start] FATAL: o Puma encerrou (exit $codigo) — derrubando o serviço pro Render reiniciar" >&2
else
  wait "$sidekiq_pid" 2>/dev/null
  codigo=$?
  echo "[demo-start] FATAL: o Sidekiq encerrou (exit $codigo) — derrubando o serviço pro Render reiniciar (fila morta em silêncio atrás de serviço Live é a falha que este desenho existe pra impedir)" >&2
fi
desligar
# Filho que morre sem ser chamado é falha mesmo saindo com 0 (o
# Sidekiq, por exemplo, sai 0 no desligamento gracioso dele): o
# serviço só pode cair por sinal do Render, tratado no trap acima.
[ "$codigo" -eq 0 ] && codigo=1
exit "$codigo"
