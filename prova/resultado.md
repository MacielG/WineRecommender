# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 21:54:17
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50908213107
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 1

db:prepare — trecho decisivo (anúncio da exceção):
```
(nenhum anúncio de exceção localizado; primeiras 40 linhas do log)
time="2026-12-21T21:58:18Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
bundler: failed to load command: rails (/usr/local/bundle/bin/rails)
/usr/local/lib/ruby/3.3.0/bundler/definition.rb:570:in `materialize': Could not find debug-1.13.2, aws-partitions-1.1324.0, rexml-3.5.0 in locally installed gems (Bundler::GemNotFound)
	from /usr/local/lib/ruby/3.3.0/bundler/definition.rb:203:in `specs'
	from /usr/local/lib/ruby/3.3.0/bundler/definition.rb:270:in `specs_for'
	from /usr/local/lib/ruby/3.3.0/bundler/runtime.rb:18:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler.rb:162:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:159:in `with_level'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:111:in `silence'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `<top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `require_relative'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `kernel_load'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:23:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:451:in `exec'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:34:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:28:in `start'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:28:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/friendly_errors.rb:117:in `with_friendly_errors'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:20:in `<top (required)>'
	from /usr/local/bin/bundle:25:in `load'
	from /usr/local/bin/bundle:25:in `<main>'
```

Últimas linhas do db:prepare:
```
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `require_relative'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `kernel_load'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:23:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:451:in `exec'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:34:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:28:in `start'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:28:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/friendly_errors.rb:117:in `with_friendly_errors'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:20:in `<top (required)>'
	from /usr/local/bin/bundle:25:in `load'
	from /usr/local/bin/bundle:25:in `<main>'
```
- `db/schema.rb`: db:prepare NÃO ficou verde (exit 1) — schema não gerado nesta execução. Item 16 segue pendente.
- Boot do servidor + GET /health: HTTP 000

Log do boot/HTTP:
```
time="2026-12-21T21:58:18Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000
--- corpo da resposta /health ---

--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---
bundler: failed to load command: rails (/usr/local/bundle/bin/rails)
/usr/local/lib/ruby/3.3.0/bundler/definition.rb:570:in `materialize': Could not find debug-1.13.2, aws-partitions-1.1324.0, rexml-3.5.0 in locally installed gems (Bundler::GemNotFound)
	from /usr/local/lib/ruby/3.3.0/bundler/definition.rb:203:in `specs'
	from /usr/local/lib/ruby/3.3.0/bundler/definition.rb:270:in `specs_for'
	from /usr/local/lib/ruby/3.3.0/bundler/runtime.rb:18:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler.rb:162:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:159:in `with_level'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:111:in `silence'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `<top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `require_relative'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `kernel_load'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:23:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:451:in `exec'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:34:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:28:in `start'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:28:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/friendly_errors.rb:117:in `with_friendly_errors'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:20:in `<top (required)>'
	from /usr/local/bin/bundle:25:in `load'
	from /usr/local/bin/bundle:25:in `<main>'
--- puma: últimas 20 linhas ---
	from /usr/local/lib/ruby/3.3.0/bundler.rb:162:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:159:in `with_level'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:111:in `silence'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `<top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `require_relative'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `kernel_load'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:23:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:451:in `exec'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:34:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:28:in `start'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:28:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/friendly_errors.rb:117:in `with_friendly_errors'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:20:in `<top (required)>'
	from /usr/local/bin/bundle:25:in `load'
	from /usr/local/bin/bundle:25:in `<main>'
```
- RSpec (spec/): exit 1 — resumo não encontrado no log

RSpec — trecho decisivo (anúncio da exceção):
```
(nenhum anúncio de exceção localizado; primeiras 40 linhas do log)
time="2026-12-21T21:59:39Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
bundler: failed to load command: rspec (/usr/local/bundle/bin/rspec)
/usr/local/lib/ruby/3.3.0/bundler/definition.rb:570:in `materialize': Could not find debug-1.13.2, aws-partitions-1.1324.0, rexml-3.5.0 in locally installed gems (Bundler::GemNotFound)
	from /usr/local/lib/ruby/3.3.0/bundler/definition.rb:203:in `specs'
	from /usr/local/lib/ruby/3.3.0/bundler/definition.rb:270:in `specs_for'
	from /usr/local/lib/ruby/3.3.0/bundler/runtime.rb:18:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler.rb:162:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:159:in `with_level'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:111:in `silence'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `<top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `require_relative'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `kernel_load'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:23:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:451:in `exec'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:34:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:28:in `start'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:28:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/friendly_errors.rb:117:in `with_friendly_errors'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:20:in `<top (required)>'
	from /usr/local/bin/bundle:25:in `load'
	from /usr/local/bin/bundle:25:in `<main>'
```

Últimas linhas do RSpec:
```
time="2026-12-21T21:59:39Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
bundler: failed to load command: rspec (/usr/local/bundle/bin/rspec)
/usr/local/lib/ruby/3.3.0/bundler/definition.rb:570:in `materialize': Could not find debug-1.13.2, aws-partitions-1.1324.0, rexml-3.5.0 in locally installed gems (Bundler::GemNotFound)
	from /usr/local/lib/ruby/3.3.0/bundler/definition.rb:203:in `specs'
	from /usr/local/lib/ruby/3.3.0/bundler/definition.rb:270:in `specs_for'
	from /usr/local/lib/ruby/3.3.0/bundler/runtime.rb:18:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler.rb:162:in `setup'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:159:in `with_level'
	from /usr/local/lib/ruby/3.3.0/bundler/ui/shell.rb:111:in `silence'
	from /usr/local/lib/ruby/3.3.0/bundler/setup.rb:26:in `<top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `require_relative'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:56:in `kernel_load'
	from /usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:23:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:451:in `exec'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:34:in `dispatch'
	from /usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
	from /usr/local/lib/ruby/3.3.0/bundler/cli.rb:28:in `start'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:28:in `block in <top (required)>'
	from /usr/local/lib/ruby/3.3.0/bundler/friendly_errors.rb:117:in `with_friendly_errors'
	from /usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:20:in `<top (required)>'
	from /usr/local/bin/bundle:25:in `load'
	from /usr/local/bin/bundle:25:in `<main>'
```
- Mapa de falhas do RSpec: a geração/cópia do JSON falhou (execução JSON exit 1) — ver artefato de logs (rspec-json.log/rspec-json-cp.log).

**Veredito: NÃO PROVADO nesta execução — HTTP=000, RSpec exit=1 (resumo não encontrado no log). Diagnóstico nos logs acima.**
