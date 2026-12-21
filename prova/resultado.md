# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 22:09:48
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50911112012
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5297 bytes).
- `db/schema.rb` commitado e enviado à branch prova-wine pela harness.
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-21T22:13:19Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-21T22:13:21.491Z"}
--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---
=> Booting Puma
=> Rails 7.1.6 application starting in test 
=> Run `bin/rails server --help` for more startup options
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
Puma starting in single mode...
* Puma version: 6.6.1 ("Return to Forever")
* Ruby version: ruby 3.3.0 (2023-12-25 revision 5124f9ac75) [x86_64-linux]
*  Min threads: 5
*  Max threads: 5
*  Environment: test
*          PID: 45
* Listening on http://0.0.0.0:3000
Use Ctrl-C to stop
--- puma: últimas 20 linhas ---
=> Booting Puma
=> Rails 7.1.6 application starting in test 
=> Run `bin/rails server --help` for more startup options
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
Puma starting in single mode...
* Puma version: 6.6.1 ("Return to Forever")
* Ruby version: ruby 3.3.0 (2023-12-25 revision 5124f9ac75) [x86_64-linux]
*  Min threads: 5
*  Max threads: 5
*  Environment: test
*          PID: 45
* Listening on http://0.0.0.0:3000
Use Ctrl-C to stop
```
- RSpec (spec/): exit 1 — 91 examples, 14 failures

RSpec — trecho decisivo (anúncio da exceção):
```

  1) WinesController POST #create when user is signed in with valid parameters creates a new wine
     Failure/Error: if @wine.save

     TypeError:
       no implicit conversion of Hash into String
     # ./app/controllers/wines_controller.rb:29:in `create'
     # /usr/local/bundle/gems/turbo-rails-2.0.23/lib/turbo-rails.rb:24:in `with_request_id'
     # /usr/local/bundle/gems/turbo-rails-2.0.23/app/controllers/concerns/turbo/request_id_tracking.rb:10:in `turbo_tracking_request_id'
     # /usr/local/bundle/gems/actiontext-7.1.6/lib/action_text/rendering.rb:23:in `with_renderer'
     # /usr/local/bundle/gems/actiontext-7.1.6/lib/action_text/engine.rb:69:in `block (4 levels) in <class:Engine>'
     # /usr/local/bundle/gems/rails-controller-testing-1.0.5/lib/rails/controller/testing/template_assertions.rb:62:in `process'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:35:in `block in process'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:104:in `catch'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:104:in `_catch_warden'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:35:in `process'
     # /usr/local/bundle/gems/rails-controller-testing-1.0.5/lib/rails/controller/testing/integration.rb:16:in `block (2 levels) in <module:Integration>'
     # ./spec/controllers/wines_controller_spec.rb:80:in `block (6 levels) in <top (required)>'
     # ./spec/controllers/wines_controller_spec.rb:79:in `block (5 levels) in <top (required)>'
     # ------------------
     # --- Caused by: ---
     # TypeError:
     #   no implicit conversion of Hash into String
     #   ./app/controllers/wines_controller.rb:29:in `create'

  2) WinesController POST #create when user is signed in with valid parameters redirects to the created wine
     Failure/Error: if @wine.save

     TypeError:
       no implicit conversion of Hash into String
     # ./app/controllers/wines_controller.rb:29:in `create'
     # /usr/local/bundle/gems/turbo-rails-2.0.23/lib/turbo-rails.rb:24:in `with_request_id'
     # /usr/local/bundle/gems/turbo-rails-2.0.23/app/controllers/concerns/turbo/request_id_tracking.rb:10:in `turbo_tracking_request_id'
```

Últimas linhas do RSpec:
```
Deprecation Warnings:

Rails 7.1 has deprecated the singular fixture_path in favour of an array.You should migrate to plural:


If you need more of the backtrace for any of these deprecations to
identify where to make the necessary changes, you can configure
`config.raise_errors_for_deprecations!`, and it will turn the
deprecation warnings into errors, giving you the full backtrace.

Finished in 1.46 seconds (files took 1.28 seconds to load)
91 examples, 14 failures

Failed examples:

rspec ./spec/controllers/wines_controller_spec.rb:78 # WinesController POST #create when user is signed in with valid parameters creates a new wine
rspec ./spec/controllers/wines_controller_spec.rb:84 # WinesController POST #create when user is signed in with valid parameters redirects to the created wine
rspec ./spec/controllers/wines_controller_spec.rb:99 # WinesController POST #create when user is signed in with invalid parameters does not create a new wine
rspec ./spec/controllers/wines_controller_spec.rb:105 # WinesController POST #create when user is signed in with invalid parameters renders the new template
rspec ./spec/jobs/generate_report_job_spec.rb:23 # GenerateReportJob#perform updates report status to processing
rspec ./spec/jobs/generate_report_job_spec.rb:52 # GenerateReportJob#perform when report type is PDF generates PDF file
rspec ./spec/models/report_spec.rb:10 # Report validations is expected to validate that :report_type is either ‹"pdf"› or ‹"csv"›
rspec ./spec/models/report_spec.rb:35 # Report#export_as_pdf generates PDF document
rspec ./spec/models/report_spec.rb:51 # Report#recommendations_data orders recommendations by score descending
rspec ./spec/models/user_spec.rb:7 # User validations is expected to validate that :email is case-sensitively unique
rspec ./spec/models/wine_spec.rb:21 # Wine.by_price_range returns wines within price range
rspec ./spec/models/wine_spec.rb:34 # Wine.by_grape_type returns wines by grape type
rspec ./spec/models/wine_spec.rb:61 # Wine.search searches by name
rspec ./spec/models/wine_spec.rb:67 # Wine.search searches by region

```
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 1 — 91 examples, 14 failures — `prova/rspec-falhas.json` gravado (41128 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=1 (91 examples, 14 failures). Diagnóstico nos logs acima.**
