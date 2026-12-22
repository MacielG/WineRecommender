#!/usr/bin/env bash
# Prova do WineRecommender — executada no GitHub Actions (branch prova-wine).
#
# O que ela faz, sem alterar nenhum arquivo do app:
#   1. Tenta o build da stack do app como commitada (docker compose build).
#   2. Sobe a harness (infra do compose do app + serviço "prova", cuja imagem
#      inclui o grupo test — ver Dockerfile.prova).
#   3. Dentro do serviço prova: db:prepare, boot do servidor + GET /health,
#      e a suíte RSpec de spec/.
# Escreve o resumo em prova/resultado.md (o workflow grava de volta na branch)
# e os logs completos em prova/logs/ (o workflow sobe como artefato).
# Run #3 (21/12/2026): o app ganhou os arquivos de boot padrão
# (config/environment.rb, bin/rails, bin/rake, bin/setup; commit 4788a63c na
# master, espelhado nesta branch). Este toque no script é só o gatilho do
# workflow (paths) — nenhuma mudança de comportamento da harness.
# Run #4 (21/12/2026): o Gemfile ganhou de volta o bootsnap
# (gem "bootsnap", require: false; commit d46effa9 na master, espelhado
# nesta branch) e o Gemfile.lock foi regenerado. Mesmo papel deste toque:
# só o gatilho do workflow — nenhuma mudança de comportamento da harness.
# Run #5 (21/12/2026): o app ganhou o Rakefile padrão do Rails 7.1 e a
# declaração do narray foi corrigida para gem "numo-narray", "~> 0.9"
# (commit 68d6a57f na master, espelhado nesta branch), com o Gemfile.lock
# regenerado. Mesmo papel deste toque: só o gatilho do workflow.
# Run #6 (21/12/2026): o app ganhou o config.ru padrão do Rails 7.1
# (commit c7f47714 na master, espelhado nesta branch). E a harness mudou de
# comportamento DE VERDADE desta vez: cada passo que falha grava no
# resultado.md também o trecho decisivo do log (o anúncio da exceção —
# classe, mensagem e primeiras linhas do trace), via trecho_excecao() —
# correção do limite medido na Run #5, em que a linha do erro de
# inicialização ficou fora das caudas gravadas.
# Run #9 (21/12/2026): redisparo da MESMA árvore da Run #8 (+ a deleção do
# entrypoint legado, que já estava na branch). A Run #8 executou a prova
# (5m16s), mas o commit de resultado não pousou: a deleção do entrypoint
# (f5e70a31) moveu a branch entre o checkout e o push do passo final do
# workflow — push rejeitado (non-fast-forward) e o job fechou em Failure.
# Defesa registrada: nada se empurra pra prova-wine entre o disparo e o
# pouso do resultado. Este toque é só o gatilho.
# Run #8 (21/12/2026): o app recebeu o LOTE INTEIRO da auditoria do scaffold
# (18 RESTAURAR + 1 REMOVER; commit do lote na master, espelhado nesta branch).
# E a harness ganhou o passo 3a-bis: com o db:prepare verde, o db/schema.rb
# gerado dentro do contêiner é copiado pro checkout e commitado nesta branch
# pelo próprio script (item 16 do lote — o schema nasce do prepare verde, não
# se escreve à mão); sem prepare verde, o item fica registrado como pendente
# no resultado, com o motivo.
# Run #10 (21/12/2026): removida a linha 22 de config/initializers/devise.rb
# (config.expire_auth_token_on_change — a opção não existe no Devise 4.9.4;
# defeito nº 9 medido na Run #9; commit aa4bf040 na master, espelhado nesta
# branch). Este toque é só o gatilho do workflow — nenhuma mudança de
# comportamento da harness.
# Run #11 (21/12/2026): auditoria do devise.rb INTEIRO contra a fonte primária
# do Devise 4.9.4 (template do gerador + mattr_accessor de lib/devise.rb +
# Devise::Models.config dos módulos), por ordem dele de estudar a documentação
# e aplicar a escolha mais robusta em vez de corrigir linha a linha: a linha
# lockout_strategy virou lock_strategy (setter real, valor :failed_attempts
# válido) e a linha config.failed_attempts foi REMOVIDA (não é opção do
# Devise — é atributo/coluna do model Lockable; o limiar é maximum_attempts,
# que o arquivo já define). Todas as demais linhas conferem com um setter real
# da 4.9.4 e ficaram intocadas. Commit 12f9f321 na master, espelhado nesta
# branch. Este toque é só o gatilho do workflow.
# Run #12 (21/12/2026): auditoria dos TRÊS arquivos de ambiente
# (config/environments/test.rb, development.rb, production.rb) contra a fonte
# primária do Rails (templates da tag v7.1.3 + existência de cada setter nas
# classes de configuração da 7.1.6, a versão do lock), na mesma régua robusta
# da auditoria do devise.rb: development.rb e production.rb conferem por
# inteiro (toda atribuição é setter real ou chave consumida pelo framework —
# nada removido); no test.rb, a linha
# config.active_record.query_cache_enabled = false foi REMOVIDA com o seu
# comentário (defeito nº 11, medido na Run #11: a chave não é setter do módulo
# ActiveRecord nem da Base, não está na lista de exceções do Railtie e a
# aplicação no on_load é sem guarda — NoMethodError; na 7.1 o query cache é
# estado por conexão, sem config de ambiente). Commit na master, espelhado
# nesta branch. Este toque é só o gatilho do workflow.
# Run #13 (21/12/2026): diagnóstico do defeito nº 12 na fonte primária do
# Devise 4.9.4 — o método devise chega aos models pelo hook
# ActiveSupport.on_load(:active_record) { extend Devise::Models } de
# lib/devise/orm/active_record.rb, e quem carrega esse arquivo é o
# initializer do app (template do gerador, seção ORM configuration): o
# config/initializers/devise.rb deste app é um placeholder escrito à mão e
# NÃO tinha a linha require 'devise/orm/active_record' — o hook nunca era
# registrado e o corpo de User chamava devise sem o método existir. A
# correção restaura a seção ORM canônica do template 4.9.4 no initializer
# (commit na master, espelhado nesta branch). Este toque é só o gatilho do
# workflow.
# Run #14 (21/12/2026): correções nomeadas dos defeitos nº 13 e nº 14,
# medidos na Run #13 — sai o t.index :user_id redundante da migration
# 20240101000006 (o t.references :user já cria o índice; o t.index
# :created_at fica) e o share_buttons do application_helper passa a somar
# os dois link_to como expressões (a string de classe do primeiro fecha
# antes do +, que concatena os links, não a string). Commit na master,
# espelhado nesta branch. Este toque é só o gatilho do workflow.
# Run #15 (21/12/2026): correção nomeada do defeito nº 15, medido na
# Run #14 — os specs de policy (spec/policies/*_spec.rb) morriam no load
# com undefined method 'permissions': o DSL permissions dos specs do
# Pundit não estava carregado. O spec/rails_helper.rb — o helper que os
# dois specs carregam (require 'rails_helper' no topo) — ganha a linha
# require "pundit/rspec" logo após o require 'rspec/rails' (commit
# 9f52e59b na master, espelhado nesta branch). Este toque é só o gatilho
# do workflow.
# Run #16 (21/12/2026): RUN DE MAPEAMENTO — decisão dele de mapear as 83
# falhas da Run #15 por causa ANTES de corrigir qualquer grupo. NENHUMA
# correção de app, spec ou Gemfile nesta rodada: a única mudança é esta
# harness, que ganha o passo 3c-bis — o RSpec roda uma segunda vez com
# --format json --out e o inventário completo (um objeto por exemplo, com
# status, full_description e exception{class,message,backtrace}) é
# gravado em prova/rspec-falhas.json dentro do contêiner, copiado pro
# checkout e commitado nesta branch pelo próprio script (mesmo mecanismo
# do schema.rb do passo 3a-bis; o caminho não está nos paths do workflow
# e o commit vai com [skip ci], sem redisparo). Motivo: o artefato
# prova-logs do Actions não é baixável pelo conector — nas Runs #5 e #15
# só parte das falhas pôde ser nomeada a partir das caudas do
# resultado.md. Com o JSON versionado, o mapa causa → exemplos →
# arquivos sai do inventário inteiro, não da amostra da cauda.
# Run #17 (21/12/2026): LOTE 1 do mapa da Run #16 (autorização dele) —
# causas A + E + C, que cobrem 75 dos 83 exemplos vermelhos. (A) Causa A
# (58, defeito de app): app/models/user.rb perde a declaração
# store :preferences (serialização feita pra coluna string) sobre a
# coluna jsonb users.preferences — todo User.new morria no
# init_preferences com TypeError (Hash em coluna serializada como
# String); o preferences vira jsonb nativo (lê/escreve o Hash direto) e
# os cinco acessores que o store fornecia viram métodos sobre o Hash da
# coluna, com chaves string. (E) Causa E (14, dependência faltante): os
# matchers do shoulda-matchers (validate_presence_of, belong_to, …) não
# existiam no bundle — a gem entra no grupo :test do Gemfile e o
# spec/rails_helper.rb ganha o bloco canônico Shoulda::Matchers.configure
# (integrate rspec + rails). (C) Causa C (3, dependência faltante): a
# gem rails-controller-testing entra no grupo :test (o assigns dos specs
# de controller foi extraído do core pro gem na era Rails 5+; a própria
# mensagem de erro a nomeia). Gemfile.lock regenerado (170 specs; só as
# duas gems novas entram). Commit 47c1b07d na master, espelhado nesta
# branch. Este toque é só o gatilho do workflow.
# Run #18 (21/12/2026): LOTE 2 do mapa, metade F+G (autorização dele) —
# os dois specs de job (spec/jobs/generate_recommendations_job_spec.rb e
# spec/jobs/generate_report_job_spec.rb) foram reescritos na stack
# Sidekiq, que é a do app (os jobs fazem include Sidekiq::Job, sem
# ActiveJob): saem o matcher have_enqueued_job e o perform_now; entram
# require 'sidekiq/testing' + Sidekiq::Testing.fake!, a contagem de
# JobClass.jobs com os args conferidos nos exemplos de fila, e a execução
# direta JobClass.new.perform(...) nos exemplos de comportamento —
# asserções e intenções idênticas, 14/14 exemplos em 1:1 com o inventário
# da Run #17. Commit 081faac8 na master, espelhado nesta branch. A metade
# D do lote 2 (specs de escrita de wines) NÃO entrou: a condição de
# parada disparou — o namespace admin declarado nas rotas não tem
# controller nenhum no código — e o D se juntou à decisão ampliada da
# superfície de escrita (Lote 3). Este toque é só o gatilho do workflow.
# Run #19 (21/12/2026): a Run #18 foi INVALIDADA por defeito de build
# DESTA harness (não do app): o Dockerfile.prova copiava só o Gemfile
# antes do bundle install — sem o lock no contexto, o install resolvia
# as versões FRESCAS do dia e o COPY . . seguinte sobrescrevia o
# Gemfile.lock da imagem pelo lock versionado; no runtime, o bundle exec
# materializava contra o lock e não achava as versões fixadas dele
# (Bundler::GemNotFound: debug-1.13.2, aws-partitions-1.1324.0,
# rexml-3.5.0 — os três passos morreram nisso, sem tocar no app).
# Correção de harness, uma linha: o Dockerfile.prova passa a copiar
# Gemfile E Gemfile.lock antes do install (build determinístico,
# fixado no lock versionado — a mesma forma do Dockerfile do app).
# Esta Run #19 re-mede o lote 2 F+G que a #18 não mediu.
# Run #20 (21/12/2026): LOTE 3 AMPLIADO (decisão dele) — o app vira o
# que os specs pressupõem, não o contrário. (1) Superfície pública de
# escrita real: config/routes.rb perde o only: [:index, :show] de wines
# e vira resources :wines completo — as ações new/create/edit/update/
# destroy que o WinesController público já implementa ficam alcançáveis.
# (2) A declaração morta do namespace admin (resources :wines sem
# controller nenhum no código — a listagem de app/controllers não tem
# diretório admin/) é APAGADA das rotas; o bloco só declarava wines
# (condição de parada conferida antes). (3) N1 resolvido: a WinePolicy
# chama user.admin? em update?/destroy? e o User não tinha o método nem
# a coluna (schema conferido: users sem admin/role) — a migration
# 20240101000007 adiciona a coluna admin (boolean, default false, null
# false) e o admin? nasce do atributo. Nenhum spec foi alterado: os 7
# exemplos D (GET #new ×3, POST #create ×4) e os 2 do N1 executam contra
# o app real. Commit 93d49f8a na master, espelhado nesta branch. Com o
# prepare verde, o schema.rb regenerado (versão 2024_01_01_000007) é
# capturado pela harness no passo do schema. Este toque é só o gatilho
# do workflow.
# Run #21 (21/12/2026): LOTE 4 do mapa (decisão dele) — A′ + família N3.
# (1) A′: app/models/wine.rb perde o store :chemical_composition sobre a
# coluna jsonb (o gêmeo da causa A, revelado pela Run #20 nos POST #create:
# TypeError Hash→String no @wine.save) e ganha os quatro acessores como
# métodos sobre o Hash nativo, no padrão provado do lote 1 no User —
# pré-voo por clone conferido por hash: o consumo é pelo Hash (to_vector,
# factory, seeds, strong params) + os getters na view wines/show, todos
# preservados dentro do próprio wine.rb. (2) Família N3: o
# Report#export_as_pdf chamava table.rows sem argumento, mas no
# prawn-table 0.2.2 rows(row_spec) exige 1 (fonte da gem conferida) —
# ArgumentError medido na Run #20 (report.rb:76); a iteração vira
# table.cells.each { |cell| cell.size = 9 }, mesma intenção (fonte 9 em
# toda célula), sem tocar na assinatura nem no retorno (o
# Prawn::Document que o spec espera e o job renderiza) — reprodução
# local com prawn 2.5.0 + prawn-table 0.2.2: o código original levanta
# o mesmo ArgumentError e o corrigido devolve um Document cujo render
# começa com %PDF. Commit 98a554b4 na master, espelhado nesta branch.
# Este toque é só o gatilho do workflow.
# Run #22 (21/12/2026): ETAPA 2 da sequência aprovada da Protocolo —
# run de MEDIÇÃO, sem nenhuma correção de app ou spec. A harness ganha o
# passo 3a-ter, executado depois do db:prepare e antes do boot/suíte:
# (H) imprime a contagem de wines do banco de teste recém-preparado
# (a ENTRADA, total e nos quatro escopos contados) e roda os 4 exemplos
# do H isolados com a seed 20261221 registrada; (F+G) executa o
# prova/diagnostico-etapa2.rb dentro do serviço prova — o script monta o
# cenário dos specs (user + report pdf + 5 recommendations, em transação
# revertida), roda o GenerateReportJob de verdade e depois repete o
# caminho PDF FORA do rescue do job, fase a fase (export_as_pdf, render,
# File.write, update e mailer), imprimindo classe, mensagem e backtrace
# da exceção que o perform resgata e engole. Os dois diagnósticos vão
# pro prova/resultado.md, commitado pelo passo final do workflow.
# Este script sempre sai com exit 0: o veredito vai no resultado.md.
set -u
cd "$(dirname "$0")/.."
mkdir -p prova/logs
RES=prova/resultado.md
COMPOSE_PROVA="docker compose -f docker-compose.yml -f docker-compose.prova.yml"
RUN_URL="${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:-MacielG/WineRecommender}/actions/runs/${GITHUB_RUN_ID:-local}"

{
  echo "# Prova WineRecommender — resultado"
  echo
  echo "- Data (UTC): $(date -u '+%Y-%m-%d %H:%M:%S')"
  echo "- Execução: $RUN_URL"
  echo "- Branch: prova-wine"
  echo
} > "$RES"

# Grava no resultado.md o trecho onde a exceção de um passo é ANUNCIADA
# (classe + mensagem + primeiras linhas do trace), não só a cauda do log.
# Correção da Run #5: as caudas gravadas mostravam apenas os frames internos
# do Rails (railties/run_initializers/load_tasks) — a linha da exceção ficava
# fora do resultado.md e o erro de inicialização ficou sem nome medido, preso
# no artefato de logs. A partir da Run #6, todo passo que falha grava também
# este trecho decisivo no próprio registro da branch.
trecho_excecao() {
  local log="$1" rotulo="$2" inicio de
  inicio=$(grep -n -m 1 -E 'rails aborted!|An error occurred|error occurred while|cannot load such file|uninitialized constant|undefined (method|local variable)|Failure/Error' "$log" | cut -d: -f1)
  if [ -z "$inicio" ]; then
    inicio=$(grep -n -m 1 -E '[A-Za-z_:]+(Error|Exception)\b' "$log" | cut -d: -f1)
  fi
  {
    echo
    echo "${rotulo} — trecho decisivo (anúncio da exceção):"
    echo '```'
    if [ -n "$inicio" ]; then
      de=$(( inicio > 3 ? inicio - 2 : 1 ))
      sed -n "${de},$(( inicio + 30 ))p" "$log"
    else
      echo "(nenhum anúncio de exceção localizado; primeiras 40 linhas do log)"
      head -n 40 "$log"
    fi
    echo '```'
  } >> "$RES"
}

# --- 1. Build da stack do app, como commitada --------------------------------
echo "== [1/3] docker compose build (stack do app) =="
docker compose build > prova/logs/app-build.log 2>&1
APP_BUILD_EXIT=$?
echo "- Build da stack do app (\`docker compose build\`): exit $APP_BUILD_EXIT" >> "$RES"
if [ "$APP_BUILD_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/app-build.log "Build do app"
  { echo; echo "Últimas linhas do build do app:"; echo '```'; tail -n 15 prova/logs/app-build.log; echo '```'; } >> "$RES"
fi

# --- 2. Harness: infra do app + serviço prova --------------------------------
echo "== [2/3] harness: up (postgres, redis, prova) =="
$COMPOSE_PROVA up -d --build prova > prova/logs/harness-up.log 2>&1
UP_EXIT=$?
echo "- Subida da harness (compose do app + compose.prova): exit $UP_EXIT" >> "$RES"
if [ "$UP_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/harness-up.log "Subida da harness"
  { echo; echo "Últimas linhas da subida da harness:"; echo '```'; tail -n 25 prova/logs/harness-up.log; echo '```'; } >> "$RES"
  echo >> "$RES"
  echo "**Veredito: NÃO PROVADO — a harness não subiu; boot/HTTP/RSpec não executados.**" >> "$RES"
  exit 0
fi

# --- 3a. Banco de teste -------------------------------------------------------
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails db:prepare' > prova/logs/db-prepare.log 2>&1
DB_EXIT=$?
echo "- \`rails db:prepare\` (RAILS_ENV=test): exit $DB_EXIT" >> "$RES"
if [ "$DB_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/db-prepare.log "db:prepare"
  { echo; echo "Últimas linhas do db:prepare:"; echo '```'; tail -n 15 prova/logs/db-prepare.log; echo '```'; } >> "$RES"
fi

# --- 3a-bis. schema.rb gerado pelo prepare verde (item 16 do lote) ------------
# O db:prepare verde gera db/schema.rb dentro do contêiner do serviço prova.
# Ele é copiado pro checkout e commitado NESTA branch pelo próprio script
# (o passo final do workflow só grava o resultado.md). O push daqui não
# redispara o workflow: db/schema.rb não está nos paths dele (e o commit vai
# com [skip ci] por garantia).
if [ "$DB_EXIT" -eq 0 ]; then
  if $COMPOSE_PROVA cp prova:/app/db/schema.rb db/schema.rb > prova/logs/schema-cp.log 2>&1 && [ -s db/schema.rb ]; then
    echo "- \`db/schema.rb\` gerado pelo db:prepare verde e copiado do contêiner ($(wc -c < db/schema.rb) bytes)." >> "$RES"
    git config user.name "github-actions[bot]"
    git config user.email "github-actions[bot]@users.noreply.github.com"
    git add db/schema.rb
    if git diff --cached --quiet; then
      echo "- \`db/schema.rb\` idêntico ao já versionado nesta branch — nada a commitar." >> "$RES"
    elif git commit -m "prova: db/schema.rb gerado no db:prepare verde (execução ${GITHUB_RUN_ID:-local}) [skip ci]" > prova/logs/schema-commit.log 2>&1 && git push origin HEAD:prova-wine > prova/logs/schema-push.log 2>&1; then
      echo "- \`db/schema.rb\` commitado e enviado à branch prova-wine pela harness." >> "$RES"
    else
      echo "- \`db/schema.rb\` gerado e copiado, mas o commit/push a partir do script falhou — ver artefato de logs (schema-commit.log/schema-push.log)." >> "$RES"
    fi
  else
    echo "- \`db/schema.rb\`: db:prepare verde, mas a cópia do contêiner falhou — ver artefato de logs (schema-cp.log). Item 16 segue pendente." >> "$RES"
  fi
else
  echo "- \`db/schema.rb\`: db:prepare NÃO ficou verde (exit $DB_EXIT) — schema não gerado nesta execução. Item 16 segue pendente." >> "$RES"
fi

# --- 3a-ter. Medição da Etapa 2 (Run #22): H + resíduo F+G -------------------
# Diagnóstico puro, depois do db:prepare e antes do boot/suíte. Nenhum
# arquivo do app e nenhum spec é alterado: o H é medido (contagem de
# entrada + 4 exemplos isolados com seed registrada) e o caminho PDF do
# GenerateReportJob é instrumentado por um script de diagnóstico que
# roda FORA do rescue do job (prova/diagnostico-etapa2.rb), pra exceção
# que o perform engole nascer impressa no resultado.
H_SEED=20261221
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails runner "puts \"ENTRADA_WINES_TOTAL=#{Wine.count}\"; puts \"ENTRADA_PRECO_40_80=#{Wine.by_price_range(40, 80).count}\"; puts \"ENTRADA_UVA_CABERNET_SAUVIGNON=#{Wine.by_grape_type(%q{Cabernet Sauvignon}).count}\"; puts \"ENTRADA_SEARCH_CHATEAU=#{Wine.search(%q{Château}).count}\"; puts \"ENTRADA_SEARCH_BORDEAUX=#{Wine.search(%q{Bordeaux}).count}\""' > prova/logs/medicao-h-entrada.log 2>&1
H_COUNT_EXIT=$?
echo "- Medição H (Run #22) — contagem de entrada após o \`db:prepare\`: exit $H_COUNT_EXIT (seed do RSpec dos isolados: $H_SEED)" >> "$RES"
{ echo; echo "Contagem de entrada do H (banco de teste recém-preparado):"; echo '```'; cat prova/logs/medicao-h-entrada.log; echo '```'; } >> "$RES"
if [ "$H_COUNT_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/medicao-h-entrada.log "Medição H (contagem de entrada)"
fi

$COMPOSE_PROVA exec -T prova bash -c "bundle exec rspec spec/models/wine_spec.rb:21 spec/models/wine_spec.rb:34 spec/models/wine_spec.rb:61 spec/models/wine_spec.rb:67 --seed $H_SEED --format documentation" > prova/logs/medicao-h-isolados.log 2>&1
H_ISO_EXIT=$?
H_ISO_SUMMARY=$(grep -E '^[0-9]+ examples?, ' prova/logs/medicao-h-isolados.log | tail -1)
H_ISO_SUMMARY=${H_ISO_SUMMARY:-resumo não encontrado no log}
echo "- Medição H (Run #22) — 4 exemplos isolados (spec/models/wine_spec.rb:21/:34/:61/:67, --seed $H_SEED): exit $H_ISO_EXIT — $H_ISO_SUMMARY" >> "$RES"
{
  echo
  echo "Falhas/resumo dos 4 exemplos isolados do H:"
  echo '```'
  if grep -q '^Failures:' prova/logs/medicao-h-isolados.log; then
    sed -n '/^Failures:/,$p' prova/logs/medicao-h-isolados.log
  else
    tail -n 30 prova/logs/medicao-h-isolados.log
  fi
  echo '```'
} >> "$RES"

$COMPOSE_PROVA exec -T prova bash -c 'cat > /tmp/diagnostico-etapa2.rb' < prova/diagnostico-etapa2.rb > prova/logs/medicao-fg-copia.log 2>&1
FG_COPIA_EXIT=$?
if [ "$FG_COPIA_EXIT" -eq 0 ]; then
  $COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails runner /tmp/diagnostico-etapa2.rb' > prova/logs/medicao-fg.log 2>&1
  FG_EXIT=$?
else
  FG_EXIT=$FG_COPIA_EXIT
  cp prova/logs/medicao-fg-copia.log prova/logs/medicao-fg.log
fi
echo "- Medição F+G (Run #22) — diagnóstico do caminho PDF do GenerateReportJob fora do rescue: exit $FG_EXIT" >> "$RES"
{ echo; echo "Diagnóstico F+G (saída completa do rails runner):"; echo '```'; cat prova/logs/medicao-fg.log; echo '```'; } >> "$RES"

# --- 3b. Boot + HTTP ----------------------------------------------------------
$COMPOSE_PROVA exec -T prova bash -c '
  (bundle exec rails server -p 3000 -b 0.0.0.0 > /tmp/puma.log 2>&1 &)
  code=000
  for i in $(seq 1 40); do
    # Correção da Run #1: o "-w" já imprime 000 quando a conexão falha; o
    # antigo "|| echo 000" somava outro 000, gerava "000000" e o laço quebrava
    # na 1ª tentativa, sem dar a janela de 80 s ao servidor. Com "|| true" e o
    # default abaixo, code fica "000" e o laço espera de verdade.
    code=$(curl -s -o /tmp/health.body -w "%{http_code}" http://localhost:3000/health || true)
    code=${code:-000}
    [ "$code" != "000" ] && break
    sleep 2
  done
  echo "HTTP_STATUS=$code"
  echo "--- corpo da resposta /health ---"
  head -c 400 /tmp/health.body 2>/dev/null; echo
  echo "--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---"
  head -n 40 /tmp/puma.log
  echo "--- puma: últimas 20 linhas ---"
  tail -n 20 /tmp/puma.log
  pkill -f "rails server" || true
  pkill -f puma || true
' > prova/logs/http.log 2>&1
HTTP_STATUS=$(grep -o 'HTTP_STATUS=[0-9]*' prova/logs/http.log | tail -1 | cut -d= -f2)
HTTP_STATUS=${HTTP_STATUS:-sem-resposta}
echo "- Boot do servidor + GET /health: HTTP $HTTP_STATUS" >> "$RES"
{ echo; echo "Log do boot/HTTP:"; echo '```'; cat prova/logs/http.log; echo '```'; } >> "$RES"

# --- 3c. RSpec ----------------------------------------------------------------
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rspec --format progress' > prova/logs/rspec.log 2>&1
RSPEC_EXIT=$?
RSPEC_SUMMARY=$(grep -E '^[0-9]+ examples?, ' prova/logs/rspec.log | tail -1)
RSPEC_SUMMARY=${RSPEC_SUMMARY:-resumo não encontrado no log}
echo "- RSpec (spec/): exit $RSPEC_EXIT — $RSPEC_SUMMARY" >> "$RES"
if [ "$RSPEC_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/rspec.log "RSpec"
fi
{ echo; echo "Últimas linhas do RSpec:"; echo '```'; tail -n 30 prova/logs/rspec.log; echo '```'; } >> "$RES"

# --- 3c-bis. Mapa completo das falhas do RSpec em JSON (Run #16) -------------
# Segunda execução do RSpec, idêntica à do passo 3c exceto pelo formato: o
# --format json --out grava um objeto por exemplo (arquivo, descrição
# completa, status e, nas falhas, exception.class/message/backtrace) em
# /tmp/rspec-falhas.json dentro do contêiner. É inventário puro — nenhuma
# correção é aplicada nesta run. O arquivo é copiado pro checkout e
# commitado NESTA branch pelo próprio script (mesmo mecanismo do schema.rb,
# passo 3a-bis): o passo final do workflow só grava o resultado.md, e o
# artefato de logs do Actions não é baixável pelo conector.
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rspec --format progress --format json --out /tmp/rspec-falhas.json' > prova/logs/rspec-json.log 2>&1
RSPEC_JSON_EXIT=$?
RSPEC_JSON_SUMMARY=$(grep -E '^[0-9]+ examples?, ' prova/logs/rspec-json.log | tail -1)
RSPEC_JSON_SUMMARY=${RSPEC_JSON_SUMMARY:-resumo não encontrado no log da execução JSON}
if $COMPOSE_PROVA cp prova:/tmp/rspec-falhas.json prova/rspec-falhas.json > prova/logs/rspec-json-cp.log 2>&1 && [ -s prova/rspec-falhas.json ]; then
  echo "- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit $RSPEC_JSON_EXIT — $RSPEC_JSON_SUMMARY — \`prova/rspec-falhas.json\` gravado ($(wc -c < prova/rspec-falhas.json) bytes)." >> "$RES"
  git config user.name "github-actions[bot]"
  git config user.email "github-actions[bot]@users.noreply.github.com"
  git add prova/rspec-falhas.json
  if git diff --cached --quiet; then
    echo "- \`prova/rspec-falhas.json\` idêntico ao já versionado nesta branch — nada a commitar." >> "$RES"
  elif git commit -m "prova: mapa completo das falhas do RSpec em JSON (execução ${GITHUB_RUN_ID:-local}) [skip ci]" > prova/logs/rspec-json-commit.log 2>&1 && git push origin HEAD:prova-wine > prova/logs/rspec-json-push.log 2>&1; then
    echo "- \`prova/rspec-falhas.json\` commitado e enviado à branch prova-wine pela harness." >> "$RES"
  else
    echo "- \`prova/rspec-falhas.json\` gerado e copiado, mas o commit/push a partir do script falhou — ver artefato de logs (rspec-json-commit.log/rspec-json-push.log)." >> "$RES"
  fi
else
  echo "- Mapa de falhas do RSpec: a geração/cópia do JSON falhou (execução JSON exit $RSPEC_JSON_EXIT) — ver artefato de logs (rspec-json.log/rspec-json-cp.log)." >> "$RES"
fi

# --- Veredito -----------------------------------------------------------------
echo >> "$RES"
if [ "$HTTP_STATUS" = "200" ] && [ "$RSPEC_EXIT" -eq 0 ]; then
  echo "**Veredito: FUNÇÃO PROVADA — boot + HTTP $HTTP_STATUS em /health e RSpec verde ($RSPEC_SUMMARY).**" >> "$RES"
else
  echo "**Veredito: NÃO PROVADO nesta execução — HTTP=$HTTP_STATUS, RSpec exit=$RSPEC_EXIT ($RSPEC_SUMMARY). Diagnóstico nos logs acima.**" >> "$RES"
fi

$COMPOSE_PROVA down -v > /dev/null 2>&1 || true
exit 0
