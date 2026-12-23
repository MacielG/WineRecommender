# Prova WineRecommender — resultado

- Data (UTC): 2026-12-23 05:29:16
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/51256600687
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5297 bytes).
- `db/schema.rb` idêntico ao já versionado nesta branch — nada a commitar.
- Defesa H (Run #23) — contagem pós-`db:prepare` (momento 1, com os seeds do prepare): exit 0

Contagem pós-prepare (momento 1 — a impressão digital do mecanismo: 50 wines dos seeds):
```
time="2026-12-23T05:33:59Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
ENTRADA_POS_PREPARE_WINES_TOTAL=50
ENTRADA_POS_PREPARE_PRECO_40_80=6
ENTRADA_POS_PREPARE_UVA_CABERNET_SAUVIGNON=4
ENTRADA_POS_PREPARE_SEARCH_CHATEAU=3
ENTRADA_POS_PREPARE_SEARCH_BORDEAUX=3
```
- Banco de teste recriado só do schema (`db:drop db:create db:schema:load`, depois do prepare e da captura do schema): exit 0
- Defesa H (Run #23) — contagem de entrada da suíte (momento 2, banco só do schema): exit 0 (seed do RSpec dos isolados: 20261221)

Contagem de entrada da suíte (momento 2 — esperado: 0 em tudo):
```
time="2026-12-23T05:34:03Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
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

Finished in 0.28645 seconds (files took 1.53 seconds to load)
4 examples, 0 failures

Randomized with seed 20261221

```
- Diagnóstico D1 (Run #24) — conferência instrumentada do estado do GenerateReportJob: exit 0

Diagnóstico D1 — linhas D1_ (cenário, status pós-perform, subject, deliveries):
```
D1_DIAGNOSTICO=INICIO
D1_CENARIO=report_id=1 report_status_inicial=pending report_type=pdf recommendations=5
D1_STATUS_POS_PERFORM=completed
D1_FILE_PATH="recommendations_20261223.pdf"
D1_DELIVERIES_DELTA=1
D1_EMAIL_TO=joyce_schuster@feil.test
D1_EMAIL_SUBJECT="Your Wine Report is Ready for Download!"
D1_DIAGNOSTICO=FIM (transação revertida)
```
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-23T05:34:09Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-23T05:34:11.438Z"}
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
- RSpec (spec/): exit 0 — 92 examples, 0 failures

Últimas linhas do RSpec:
```
time="2026-12-23T05:34:13Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <top (required)> at /app/config/environment.rb:5)
........../usr/local/bundle/gems/actionpack-7.1.6/lib/action_controller/metal/rendering.rb:207: warning: Status code :unprocessable_entity is deprecated and will be removed in a future version of Rack. Please use :unprocessable_content instead.
./usr/local/bundle/gems/actionpack-7.1.6/lib/action_controller/metal/rendering.rb:207: warning: Status code :unprocessable_entity is deprecated and will be removed in a future version of Rack. Please use :unprocessable_content instead.
.2026-12-23T05:34:15.726Z pid=149 tid=4n1 INFO: Sidekiq 7.3.9 connecting to Redis with options {:size=>10, :pool_name=>"internal", :url=>"redis://redis:6379/1"}
.......PDF's built-in fonts have very limited support for internationalized text.
If you need full UTF-8 support, consider using an external font instead.

To disable this warning, add the following line to your code:
Prawn::Fonts::AFM.hide_m17n_warning = true
.........................................................................

Deprecation Warnings:

Rails 7.1 has deprecated the singular fixture_path in favour of an array.You should migrate to plural:


If you need more of the backtrace for any of these deprecations to
identify where to make the necessary changes, you can configure
`config.raise_errors_for_deprecations!`, and it will turn the
deprecation warnings into errors, giving you the full backtrace.

1 deprecation warning total

Finished in 2.06 seconds (files took 1.63 seconds to load)
92 examples, 0 failures

```
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 0 — 92 examples, 0 failures — `prova/rspec-falhas.json` gravado (30113 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.
- Protocolo D3 (Run #24) — reexecução 1 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Protocolo D3 (Run #24) — reexecução 2 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Protocolo D3 (Run #24) — reexecução 3 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Smoke (Etapa 6) — criação do usuário/wine de smoke: exit 0

Criação dos dados do smoke:
```
time="2026-12-23T05:34:29Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
SMOKE_USER_ID=129
SMOKE_WINE_ID=492
```
- Smoke (Etapa 6) — fluxos principais contra o app de prova: exit 0 (status por fluxo no log abaixo)

Smoke — status por fluxo:
```
time="2026-12-23T05:34:31Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
SMOKE_BOOT_PROPRIO_HEALTH=200
SMOKE_UP=500
SMOKE_HEALTH=200
SMOKE_RAIZ_SEM_SESSAO=302
SMOKE_LOGIN_PAGINA=200
SMOKE_LOGIN_POST=302
SMOKE_RAIZ=200
SMOKE_WINES_INDEX=200
SMOKE_WINE_SHOW=200
SMOKE_WINE_ROUTES=200
SMOKE_RECOMMENDATIONS=200
SMOKE_TURBO_SIGN_OUT=presente
--- puma do smoke: primeira exceção anunciada (nomeação dos 500s, D4) ---
* Listening on http://0.0.0.0:3001
Use Ctrl-C to stop
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-23 05:34:33 +0000 Rack app ("GET /up" - (127.0.0.1)): #<ActionController::RoutingError: No route matches [GET] "/up">
--- puma do smoke: últimas 15 linhas ---
=> Run `bin/rails server --help` for more startup options
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
Puma starting in single mode...
* Puma version: 6.6.1 ("Return to Forever")
* Ruby version: ruby 3.3.0 (2023-12-25 revision 5124f9ac75) [x86_64-linux]
*  Min threads: 5
*  Max threads: 5
*  Environment: test
*          PID: 246
* Listening on http://0.0.0.0:3001
Use Ctrl-C to stop
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-23 05:34:33 +0000 Rack app ("GET /up" - (127.0.0.1)): #<ActionController::RoutingError: No route matches [GET] "/up">
SERVIDOR_SMOKE_ENCERRADO_PELO_PIDFILE=sim
```
- Smoke de produção (Run #29) — `rails db:prepare` com RAILS_ENV=production (banco descartável da harness, valores dummy): exit 0
- Smoke de produção (Run #29) — runner de conferência do mailer (RAILS_ENV=production): exit 0

Smoke de produção — saída do runner (linhas PROD_):
```
PROD_DB_DATABASE=wine_recommender_production
PROD_DELIVERY_METHOD=resend
PROD_DELIVERY_CLASS=ResendDelivery
PROD_DELIVERY_API_KEY_DO_ENV=true
```
- Smoke de produção (Run #29) — veredito do passo: sim (exige prepare exit 0 + runner exit 0 + PROD_DELIVERY_METHOD=resend + PROD_DELIVERY_CLASS=ResendDelivery + PROD_DELIVERY_API_KEY_DO_ENV=true)
- Partida real da demo (Run #31) — `bash bin/demo-start.sh` (o dockerCommand do render.yaml) em produção, tmp/pids removido antes: exit 0 (medições no log abaixo)

Partida real da demo — medições e log:
```
time="2026-12-23T05:35:03Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEMO_START_HEALTH=200
DEMO_START_TENTATIVAS=5
DEMO_START_TEMPO_PORTA_S=8
DEMO_START_PORTA_ANTES_DO_SETUP=nao
DEMO_START_ERRO_TAGGED=nao
DEMO_START_HEALTH_DIRETO=308
DEMO_START_PIDFILE=presente
DEMO_START_RSS_PUMA_KB=159872
DEMO_START_RSS_SIDEKIQ_KB=0
DEMO_START_RSS_TOTAL_KB=159872
DEMO_START_RSS_LIMITE_512MB_KB=524288
DEMO_START_PROCESSO_VIVO=sim
JOB_PROCESSSET_ERRO=NameError
JOB_SIDEKIQ_PROCESSOS=-1
JOB_ENFILEIRADO_ID=2
JOB_STATUS_FINAL=pending
JOB_FILA=nao-executou
DEMO_START_SIDEKIQ_VIVO=nao
DEMO_START_JOB_FILA=nao-executou
DEMO_START_SETUP_STATUS=sem-arquivo
DEMO_START_SUPERVISAO=sem-worker-vivo
DEMO_START_ENCERRADO=sim
--- partida da demo: primeira exceção anunciada no log ---
Initial credential fetch failed: Aws::InstanceProfileCredentials::TokenRetrivalError
PDF's built-in fonts have very limited support for internationalized text.
If you need full UTF-8 support, consider using an external font instead.

To disable this warning, add the following line to your code:
Prawn::Fonts::AFM.hide_m17n_warning = true
[demo] conta de demonstração pronta: demo@winerecommender.app
I, [2026-12-23T05:35:07.899754 #407]  INFO -- :   Rendered layout layouts/mailer.html.erb (Duration: 1.7ms | Allocations: 888)
E, [2026-12-23T05:35:08.017507 #407] ERROR -- : [resend] entrega recusada: HTTP 401 {"message":"API key is invalid","name":"validation_error","statusCode":401}
[demo] relatório de demonstração: #1 (completed)
Puma starting in single mode...
* Puma version: 6.6.1 ("Return to Forever")
* Ruby version: ruby 3.3.0 (2023-12-25 revision 5124f9ac75) [x86_64-linux]
*  Min threads: 5
*  Max threads: 5
*  Environment: production
*          PID: 392
Initial credential fetch failed: Aws::InstanceProfileCredentials::TokenRetrivalError
uninitialized constant SidekiqScheduler::SidekiqSchedulerServerMiddleware
/app/config/initializers/sidekiq.rb:4:in `block (2 levels) in <main>'
/usr/local/bundle/gems/sidekiq-7.3.9/lib/sidekiq/config.rb:114:in `server_middleware'
/app/config/initializers/sidekiq.rb:3:in `block in <main>'
/usr/local/bundle/gems/sidekiq-7.3.9/lib/sidekiq.rb:99:in `configure_server'
/app/config/initializers/sidekiq.rb:1:in `<main>'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:690:in `load'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:690:in `block in load_config_initializer'
--- partida da demo: últimas 20 linhas do log ---
/usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:58:in `kernel_load'
/usr/local/lib/ruby/3.3.0/bundler/cli/exec.rb:23:in `run'
/usr/local/lib/ruby/3.3.0/bundler/cli.rb:451:in `exec'
/usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
/usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
/usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
/usr/local/lib/ruby/3.3.0/bundler/cli.rb:34:in `dispatch'
/usr/local/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
/usr/local/lib/ruby/3.3.0/bundler/cli.rb:28:in `start'
/usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:28:in `block in <top (required)>'
/usr/local/lib/ruby/3.3.0/bundler/friendly_errors.rb:117:in `with_friendly_errors'
/usr/local/lib/ruby/gems/3.3.0/gems/bundler-2.5.3/exe/bundle:20:in `<top (required)>'
/usr/local/bin/bundle:25:in `load'
/usr/local/bin/bundle:25:in `<main>'
* Listening on http://0.0.0.0:3002
Use Ctrl-C to stop
I, [2026-12-23T05:35:11.930450 #392]  INFO -- : [b37e8d3a-db6c-4292-8a3a-3a5ec99839db] Started GET "/health" for 127.0.0.1 at 2026-12-23 05:35:11 +0000
I, [2026-12-23T05:35:11.962221 #392]  INFO -- : [b37e8d3a-db6c-4292-8a3a-3a5ec99839db] Processing by HealthChecksController#index as */*
I, [2026-12-23T05:35:11.962968 #392]  INFO -- : [b37e8d3a-db6c-4292-8a3a-3a5ec99839db] Completed 200 OK in 1ms (Views: 0.3ms | ActiveRecord: 0.0ms | Allocations: 483)
- Gracefully stopping, waiting for requests to finish
```
- Partida real da demo (Run #31) — veredito do passo: nao (exige DEMO_START_HEALTH=200 + DEMO_START_PIDFILE=presente + DEMO_START_ERRO_TAGGED=nao + DEMO_START_HEALTH_DIRETO em {200, 308} — ambiente equivalente ao do Render desde a Run #33 — + DEMO_START_SIDEKIQ_VIVO=sim + DEMO_START_JOB_FILA=executado + DEMO_START_SETUP_STATUS=ok + DEMO_START_SUPERVISAO=derrubou-tudo + DEMO_START_PROCESSO_VIVO=sim + DEMO_START_ENCERRADO=sim, desde a Run #35; TEMPO_PORTA/RSS são medições registradas, não portões)

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=0 (92 examples, 0 failures), smoke de produção=sim, partida da demo=nao. Diagnóstico nos logs acima.**
