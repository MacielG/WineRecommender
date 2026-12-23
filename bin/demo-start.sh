#!/usr/bin/env bash
# Subida da demonstração pública (Render, instância gratuita única):
# prepara o banco, garante os dados da demo e roda Puma (web) e
# Sidekiq (fila, concorrência baixa) como processos irmãos na mesma
# instância — o desenho aprovado da demo. Fora da demo, o Dockerfile
# segue subindo só o Puma, como sempre.
set -e
cd "$(dirname "$0")/.."

# A partida garante o diretório que ela mesma usa: a imagem não traz
# tmp/pids (o tmp/ não é versionado) e o Puma, chamado direto pelo
# config/puma.demo.rb — sem passar por `rails server`, que é quem
# criaria o diretório —, morre ao gravar o pidfile
# tmp/pids/demo-server.pid. Medido no Render, deploy
# dep-dclkfcbncjis73b3rtbg (23/12/2026): "No such file or directory
# @ rb_sysopen - tmp/pids/demo-server.pid" (puma/launcher.rb).
mkdir -p tmp/pids

bundle exec rails db:prepare
bundle exec rails runner bin/demo_setup.rb

bundle exec sidekiq -c "${SIDEKIQ_CONCURRENCY:-2}" &
sidekiq_pid=$!
trap 'kill "$sidekiq_pid" 2>/dev/null || true' EXIT

exec bundle exec puma -C config/puma.demo.rb
