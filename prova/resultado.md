# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 02:32:26
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50714932761
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 1

Últimas linhas do build do app:
```

  11 |     WORKDIR /app

  12 |     

  13 | >>> COPY Gemfile Gemfile.lock ./

  14 |     RUN bundle install --without development test --deployment --frozen

  15 |     

--------------------

target sidekiq: failed to solve: failed to compute cache key: failed to calculate checksum of ref yzi4cyts3iegbgt64ywsbbjng::p9wedj3fmpvppgn0bytmlq765: "/Gemfile.lock": not found

```
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- Boot do servidor + GET /health: HTTP 000000

Log do boot/HTTP:
```
time="2026-12-21T02:34:13Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000000
--- corpo da resposta /health ---

--- últimas linhas do puma ---
```
- RSpec (spec/): exit 0 — 0 examples, 0 failures

Últimas linhas do RSpec:
```
time="2026-12-21T02:34:13Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
No examples found.


Finished in 0.00017 seconds (files took 0.03648 seconds to load)
0 examples, 0 failures

```

**Veredito: NÃO PROVADO nesta execução — HTTP=000000, RSpec exit=0 (0 examples, 0 failures). Diagnóstico nos logs acima.**
