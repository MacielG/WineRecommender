#!/usr/bin/env bash
# Subida da demonstração pública (Render, instância gratuita única):
# prepara o banco, garante os dados da demo e roda Puma (web) e
# Sidekiq (fila, concorrência baixa) como processos irmãos na mesma
# instância — o desenho aprovado da demo. Fora da demo, o Dockerfile
# segue subindo só o Puma, como sempre.
set -e
cd "$(dirname "$0")/.."

bundle exec rails db:prepare
bundle exec rails runner bin/demo_setup.rb

bundle exec sidekiq -c "${SIDEKIQ_CONCURRENCY:-2}" &
sidekiq_pid=$!
trap 'kill "$sidekiq_pid" 2>/dev/null || true' EXIT

exec bundle exec puma -C config/puma.demo.rb
