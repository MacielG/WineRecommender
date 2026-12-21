# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 09:20:24
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50768699103
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5246 bytes).
- `db/schema.rb` idêntico ao já versionado nesta branch — nada a commitar.
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-21T09:24:14Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-21T09:24:16.970Z"}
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
- RSpec (spec/): exit 1 — 91 examples, 31 failures

RSpec — trecho decisivo (anúncio da exceção):
```

  1) WinesController GET #new requires user to be signed in
     Failure/Error: get :new

     ActionController::UrlGenerationError:
       No route matches {:action=>"new", :controller=>"wines"}
     # /usr/local/bundle/gems/rails-controller-testing-1.0.5/lib/rails/controller/testing/template_assertions.rb:62:in `process'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:35:in `block in process'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:104:in `catch'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:104:in `_catch_warden'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:35:in `process'
     # /usr/local/bundle/gems/rails-controller-testing-1.0.5/lib/rails/controller/testing/integration.rb:16:in `block (2 levels) in <module:Integration>'
     # ./spec/controllers/wines_controller_spec.rb:43:in `block (3 levels) in <top (required)>'

  2) WinesController GET #new when user is signed in returns a success response
     Failure/Error: get :new

     ActionController::UrlGenerationError:
       No route matches {:action=>"new", :controller=>"wines"}
     # /usr/local/bundle/gems/rails-controller-testing-1.0.5/lib/rails/controller/testing/template_assertions.rb:62:in `process'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:35:in `block in process'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:104:in `catch'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:104:in `_catch_warden'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:35:in `process'
     # /usr/local/bundle/gems/rails-controller-testing-1.0.5/lib/rails/controller/testing/integration.rb:16:in `block (2 levels) in <module:Integration>'
     # ./spec/controllers/wines_controller_spec.rb:51:in `block (4 levels) in <top (required)>'

  3) WinesController GET #new when user is signed in assigns a new wine to @wine
     Failure/Error: get :new

     ActionController::UrlGenerationError:
       No route matches {:action=>"new", :controller=>"wines"}
     # /usr/local/bundle/gems/rails-controller-testing-1.0.5/lib/rails/controller/testing/template_assertions.rb:62:in `process'
```

Últimas linhas do RSpec:
```
rspec ./spec/controllers/wines_controller_spec.rb:55 # WinesController GET #new when user is signed in assigns a new wine to @wine
rspec ./spec/controllers/wines_controller_spec.rb:78 # WinesController POST #create when user is signed in with valid parameters creates a new wine
rspec ./spec/controllers/wines_controller_spec.rb:84 # WinesController POST #create when user is signed in with valid parameters redirects to the created wine
rspec ./spec/controllers/wines_controller_spec.rb:99 # WinesController POST #create when user is signed in with invalid parameters does not create a new wine
rspec ./spec/controllers/wines_controller_spec.rb:105 # WinesController POST #create when user is signed in with invalid parameters renders the new template
rspec ./spec/jobs/generate_recommendations_job_spec.rb:11 # GenerateRecommendationsJob#perform queues the job
rspec ./spec/jobs/generate_recommendations_job_spec.rb:17 # GenerateRecommendationsJob#perform generates recommendations for user
rspec ./spec/jobs/generate_recommendations_job_spec.rb:23 # GenerateRecommendationsJob#perform sends email notification
rspec ./spec/jobs/generate_recommendations_job_spec.rb:29 # GenerateRecommendationsJob#perform sends email to correct user
rspec ./spec/jobs/generate_recommendations_job_spec.rb:36 # GenerateRecommendationsJob#perform when user not found raises RecordNotFound
rspec ./spec/jobs/generate_report_job_spec.rb:12 # GenerateReportJob#perform queues the job
rspec ./spec/jobs/generate_report_job_spec.rb:18 # GenerateReportJob#perform updates report status to processing
rspec ./spec/jobs/generate_report_job_spec.rb:24 # GenerateReportJob#perform sends email notification on success
rspec ./spec/jobs/generate_report_job_spec.rb:30 # GenerateReportJob#perform sends email to correct user
rspec ./spec/jobs/generate_report_job_spec.rb:39 # GenerateReportJob#perform when report type is CSV generates CSV file
rspec ./spec/jobs/generate_report_job_spec.rb:47 # GenerateReportJob#perform when report type is PDF generates PDF file
rspec ./spec/jobs/generate_report_job_spec.rb:55 # GenerateReportJob#perform when job fails updates report status to failed
rspec ./spec/jobs/generate_report_job_spec.rb:63 # GenerateReportJob#perform when job fails sends error email
rspec ./spec/jobs/generate_report_job_spec.rb:73 # GenerateReportJob#perform when report not found raises RecordNotFound
rspec ./spec/models/report_spec.rb:10 # Report validations is expected to validate that :report_type is either ‹"pdf"› or ‹"csv"›
rspec ./spec/models/report_spec.rb:35 # Report#export_as_pdf generates PDF document
rspec ./spec/models/report_spec.rb:51 # Report#recommendations_data orders recommendations by score descending
rspec ./spec/models/user_spec.rb:7 # User validations is expected to validate that :email is case-sensitively unique
rspec ./spec/models/wine_spec.rb:21 # Wine.by_price_range returns wines within price range
rspec ./spec/models/wine_spec.rb:34 # Wine.by_grape_type returns wines by grape type
rspec ./spec/models/wine_spec.rb:61 # Wine.search searches by name
rspec ./spec/models/wine_spec.rb:67 # Wine.search searches by region
rspec ./spec/policies/wine_policy_spec.rb:43 # WinePolicy permissions update? denies other users from updating
rspec ./spec/policies/wine_policy_spec.rb:57 # WinePolicy permissions destroy? denies other users from deleting

```
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 1 — 91 examples, 31 failures — `prova/rspec-falhas.json` gravado (47317 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=1 (91 examples, 31 failures). Diagnóstico nos logs acima.**
