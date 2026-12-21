# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 03:23:00
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50720732002
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 1

Últimas linhas do db:prepare:
```
time="2026-12-21T03:25:56Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
/usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require': cannot load such file -- bootsnap/setup (LoadError)
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `block (2 levels) in replace_require'
	from /app/config/boot.rb:4:in `<top (required)>'
	from bin/rails:3:in `require_relative'
	from bin/rails:3:in `<main>'
```
- Boot do servidor + GET /health: HTTP 000

Log do boot/HTTP:
```
time="2026-12-21T03:25:57Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000
--- corpo da resposta /health ---

--- últimas linhas do puma ---
/usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require': cannot load such file -- bootsnap/setup (LoadError)
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `block (2 levels) in replace_require'
	from /app/config/boot.rb:4:in `<top (required)>'
	from bin/rails:3:in `require_relative'
	from bin/rails:3:in `<main>'
```
- RSpec (spec/): exit 1 — 0 examples, 0 failures, 11 errors occurred outside of examples

Últimas linhas do RSpec:
```
An error occurred while loading ./spec/policies/wine_policy_spec.rb. - Did you mean?
                    rspec ./spec/policies/recommendation_policy_spec.rb

Failure/Error: require File.expand_path('../config/environment', __dir__)

LoadError:
  cannot load such file -- bootsnap/setup
# ./config/boot.rb:4:in `<top (required)>'
# ./config/application.rb:1:in `require_relative'
# ./config/application.rb:1:in `<top (required)>'
# ./config/environment.rb:2:in `require_relative'
# ./config/environment.rb:2:in `<top (required)>'
# ./spec/rails_helper.rb:3:in `<top (required)>'
# ./spec/policies/wine_policy_spec.rb:1:in `<top (required)>'
No examples found.


Finished in 0.00003 seconds (files took 0.11383 seconds to load)
0 examples, 0 failures, 11 errors occurred outside of examples

```

**Veredito: NÃO PROVADO nesta execução — HTTP=000, RSpec exit=1 (0 examples, 0 failures, 11 errors occurred outside of examples). Diagnóstico nos logs acima.**
