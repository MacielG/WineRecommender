# Prova WineRecommender — resultado

- Data (UTC): 2026-12-22 12:15:33
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/51054917170
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5297 bytes).
- `db/schema.rb` idêntico ao já versionado nesta branch — nada a commitar.
- Defesa H (Run #23) — contagem pós-`db:prepare` (momento 1, com os seeds do prepare): exit 0

Contagem pós-prepare (momento 1 — a impressão digital do mecanismo: 50 wines dos seeds):
```
time="2026-12-22T12:19:15Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
ENTRADA_POS_PREPARE_WINES_TOTAL=50
ENTRADA_POS_PREPARE_PRECO_40_80=5
ENTRADA_POS_PREPARE_UVA_CABERNET_SAUVIGNON=6
ENTRADA_POS_PREPARE_SEARCH_CHATEAU=3
ENTRADA_POS_PREPARE_SEARCH_BORDEAUX=1
```
- Banco de teste recriado só do schema (`db:drop db:create db:schema:load`, depois do prepare e da captura do schema): exit 0
- Defesa H (Run #23) — contagem de entrada da suíte (momento 2, banco só do schema): exit 0 (seed do RSpec dos isolados: 20261221)

Contagem de entrada da suíte (momento 2 — esperado: 0 em tudo):
```
time="2026-12-22T12:19:18Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
ENTRADA_SUITE_WINES_TOTAL=0
ENTRADA_SUITE_PRECO_40_80=0
ENTRADA_SUITE_UVA_CABERNET_SAUVIGNON=0
ENTRADA_SUITE_SEARCH_CHATEAU=0
ENTRADA_SUITE_SEARCH_BORDEAUX=0
```
- Defesa H (Run #23) — 4 exemplos isolados contra o banco limpo (spec/models/wine_spec.rb:21/:34/:61/:67, --seed 20261221): exit 0 — 4 examples, 0 failures

Falhas/resumo dos 4 exemplos isolados do H (banco limpo):
```
Run options: include {:locations=>{"./spec/models/wine_spec.rb"=>[21, 34, 61, 67]}}

Randomized with seed 20261221

Wine
  .search
    searches by name
    searches by region
  .by_grape_type
    returns wines by grape type
  .by_price_range
    returns wines within price range

Deprecation Warnings:

Rails 7.1 has deprecated the singular fixture_path in favour of an array.You should migrate to plural:


If you need more of the backtrace for any of these deprecations to
identify where to make the necessary changes, you can configure
`config.raise_errors_for_deprecations!`, and it will turn the
deprecation warnings into errors, giving you the full backtrace.

1 deprecation warning total

Finished in 0.28797 seconds (files took 1.19 seconds to load)
4 examples, 0 failures

Randomized with seed 20261221

```
- Diagnóstico D1 (Run #24) — conferência instrumentada do estado do GenerateReportJob: exit 0

Diagnóstico D1 — linhas D1_ (cenário, status pós-perform, subject, deliveries):
```
D1_DIAGNOSTICO=INICIO
D1_CENARIO=report_id=1 report_status_inicial=completed report_type=pdf recommendations=5
D1_STATUS_POS_PERFORM=completed
D1_FILE_PATH="recommendations_20261222.pdf"
D1_DELIVERIES_DELTA=1
D1_EMAIL_TO=leesa.douglas@keebler.example
D1_EMAIL_SUBJECT="Your Wine Report is Ready for Download!"
D1_DIAGNOSTICO=FIM (transação revertida)
```
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-22T12:19:23Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-22T12:19:25.817Z"}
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
*          PID: 122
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
*          PID: 122
* Listening on http://0.0.0.0:3000
Use Ctrl-C to stop
SERVIDOR_3B_ENCERRADO_PELO_PIDFILE=sim
```
- RSpec (spec/): exit 1 — 91 examples, 2 failures

RSpec — trecho decisivo (anúncio da exceção):
```

  1) GenerateReportJob#perform updates report status to processing
     Failure/Error:
       expect {
         GenerateReportJob.new.perform(report.id)
       }.to change { report.reload.status }.to('completed')

       expected `report.reload.status` to have changed to "completed", but did not change
     # ./spec/jobs/generate_report_job_spec.rb:24:in `block (3 levels) in <main>'

  2) User validations is expected to validate that :email is case-insensitively unique
     Failure/Error: it { should validate_uniqueness_of(:email).case_insensitive }

     Shoulda::Matchers::ActiveRecord::ValidateUniquenessOfMatcher::ExistingRecordInvalid:
       validate_uniqueness_of works by matching a new record against an
       existing record. If there is no existing record, it will create one
       using the record you provide.

       While doing this, the following error was raised:

         PG::NotNullViolation: ERROR:  null value in column "email" of relation "users" violates not-null constraint
         DETAIL:  Failing row contains (39, null, null, null, null, null, null, null, {"regions": [], "max_price": 200, "min_rating": 3.0, "grape_type..., null, null, null, 2026-12-22 12:19:30.839762, 2026-12-22 12:19:30.839762, f).

       The best way to fix this is to provide the matcher with a record where
       any required attributes are filled in with valid values beforehand.
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:609:in `rescue in create_existing_record'
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:604:in `create_existing_record'
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:595:in `find_or_create_existing_record'
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:585:in `existing_record'
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:976:in `existing_value_read'
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:736:in `matches_uniqueness_without_scopes?'
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:380:in `matches?'
     # ./spec/models/user_spec.rb:7:in `block (3 levels) in <main>'
```

Últimas linhas do RSpec:
```
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:736:in `matches_uniqueness_without_scopes?'
     # /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:380:in `matches?'
     # ./spec/models/user_spec.rb:7:in `block (3 levels) in <main>'
     # ------------------
     # --- Caused by: ---
     # PG::NotNullViolation:
     #   ERROR:  null value in column "email" of relation "users" violates not-null constraint
     #   DETAIL:  Failing row contains (39, null, null, null, null, null, null, null, {"regions": [], "max_price": 200, "min_rating": 3.0, "grape_type..., null, null, null, 2026-12-22 12:19:30.839762, 2026-12-22 12:19:30.839762, f).
     #   /usr/local/bundle/gems/shoulda-matchers-6.5.0/lib/shoulda/matchers/active_record/validate_uniqueness_of_matcher.rb:606:in `block in create_existing_record'

Deprecation Warnings:

Rails 7.1 has deprecated the singular fixture_path in favour of an array.You should migrate to plural:


If you need more of the backtrace for any of these deprecations to
identify where to make the necessary changes, you can configure
`config.raise_errors_for_deprecations!`, and it will turn the
deprecation warnings into errors, giving you the full backtrace.

1 deprecation warning total

Finished in 1.58 seconds (files took 1.36 seconds to load)
91 examples, 2 failures

Failed examples:

rspec ./spec/jobs/generate_report_job_spec.rb:23 # GenerateReportJob#perform updates report status to processing
rspec ./spec/models/user_spec.rb:7 # User validations is expected to validate that :email is case-insensitively unique

```
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 1 — 91 examples, 2 failures — `prova/rspec-falhas.json` gravado (32587 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.
- Protocolo D3 (Run #24) — reexecução 1 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Protocolo D3 (Run #24) — reexecução 2 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Protocolo D3 (Run #24) — reexecução 3 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Smoke (Etapa 6) — criação do usuário/wine de smoke: exit 0

Criação dos dados do smoke:
```
time="2026-12-22T12:19:40Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
SMOKE_USER_ID=123
SMOKE_WINE_ID=492
```
- Smoke (Etapa 6) — fluxos principais contra o app de prova: exit 0 (status por fluxo no log abaixo)

Smoke — status por fluxo:
```
time="2026-12-22T12:19:41Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
SMOKE_BOOT_PROPRIO_HEALTH=200
SMOKE_UP=500
SMOKE_HEALTH=200
SMOKE_RAIZ_SEM_SESSAO=302
SMOKE_LOGIN_PAGINA=500
SMOKE_LOGIN_POST=302
SMOKE_RAIZ=500
SMOKE_WINES_INDEX=500
SMOKE_WINE_SHOW=500
SMOKE_WINE_ROUTES=500
SMOKE_RECOMMENDATIONS=500
SMOKE_TURBO_SIGN_OUT=ausente
--- puma do smoke: primeira exceção anunciada (nomeação dos 500s, D4) ---
* Listening on http://0.0.0.0:3001
Use Ctrl-C to stop
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:44 +0000 Rack app ("GET /up" - (127.0.0.1)): #<ActionController::RoutingError: No route matches [GET] "/up">
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:46 +0000 Rack app ("GET /users/sign_in" - (127.0.0.1)): #<ActionView::Template::Error: link_directory argument must be a directory>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /" - (127.0.0.1)): #<ActionView::Template::Error: link_directory argument must be a directory>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /wines" - (127.0.0.1)): #<ActionView::Template::Error: link_directory argument must be a directory>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /wines/492" - (127.0.0.1)): #<ActionView::Template::Error: link_directory argument must be a directory>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /wine_routes" - (127.0.0.1)): #<NoMethodError: undefined method `recent' for an instance of ActiveRecord::Associations::CollectionProxy>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /recommendations" - (127.0.0.1)): #<NoMethodError: undefined method `round' for nil>
--- puma do smoke: últimas 15 linhas ---
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /" - (127.0.0.1)): #<ActionView::Template::Error: link_directory argument must be a directory>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /wines" - (127.0.0.1)): #<ActionView::Template::Error: link_directory argument must be a directory>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /wines/492" - (127.0.0.1)): #<ActionView::Template::Error: link_directory argument must be a directory>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /wine_routes" - (127.0.0.1)): #<NoMethodError: undefined method `recent' for an instance of ActiveRecord::Associations::CollectionProxy>
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-22 12:19:47 +0000 Rack app ("GET /recommendations" - (127.0.0.1)): #<NoMethodError: undefined method `round' for nil>
SERVIDOR_SMOKE_ENCERRADO_PELO_PIDFILE=sim
```

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=1 (91 examples, 2 failures). Diagnóstico nos logs acima.**
