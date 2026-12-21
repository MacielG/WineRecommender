# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 02:59:22
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50717953533
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- Boot do servidor + GET /health: HTTP 000

Log do boot/HTTP:
```
time="2026-12-21T03:03:13Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000
--- corpo da resposta /health ---

--- últimas linhas do puma ---
    `rails new weblog --api`

    This generates a new Rails app in API mode in ./weblog.

    `rails new weblog --skip-action-mailer`

    This generates a new Rails app without Action Mailer in ./weblog.
    Any part of Rails can be skipped during app generation.
```
- RSpec (spec/): exit 1 — 0 examples, 0 failures, 11 errors occurred outside of examples

Últimas linhas do RSpec:
```
LoadError:
  cannot load such file -- /app/config/environment
# ./spec/rails_helper.rb:3:in `<top (required)>'
# ./spec/policies/recommendation_policy_spec.rb:1:in `<top (required)>'

An error occurred while loading ./spec/policies/wine_policy_spec.rb. - Did you mean?
                    rspec ./spec/policies/recommendation_policy_spec.rb

Failure/Error: require File.expand_path('../config/environment', __dir__)

LoadError:
  cannot load such file -- /app/config/environment
# ./spec/rails_helper.rb:3:in `<top (required)>'
# ./spec/policies/wine_policy_spec.rb:1:in `<top (required)>'
No examples found.


Finished in 0.00005 seconds (files took 0.16127 seconds to load)
0 examples, 0 failures, 11 errors occurred outside of examples

```

**Veredito: NÃO PROVADO nesta execução — HTTP=000, RSpec exit=1 (0 examples, 0 failures, 11 errors occurred outside of examples). Diagnóstico nos logs acima.**
