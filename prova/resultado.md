# Prova WineRecommender — resultado

- Data (UTC): 2026-12-23 07:35:14
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/51277381917
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5297 bytes).
- `db/schema.rb` idêntico ao já versionado nesta branch — nada a commitar.
- Defesa H (Run #23) — contagem pós-`db:prepare` (momento 1, com os seeds do prepare): exit 0

Contagem pós-prepare (momento 1 — a impressão digital do mecanismo: 50 wines dos seeds):
```
time="2026-12-23T07:38:58Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
ENTRADA_POS_PREPARE_WINES_TOTAL=50
ENTRADA_POS_PREPARE_PRECO_40_80=7
ENTRADA_POS_PREPARE_UVA_CABERNET_SAUVIGNON=5
ENTRADA_POS_PREPARE_SEARCH_CHATEAU=3
ENTRADA_POS_PREPARE_SEARCH_BORDEAUX=3
```
- Banco de teste recriado só do schema (`db:drop db:create db:schema:load`, depois do prepare e da captura do schema): exit 0
- Defesa H (Run #23) — contagem de entrada da suíte (momento 2, banco só do schema): exit 0 (seed do RSpec dos isolados: 20261221)

Contagem de entrada da suíte (momento 2 — esperado: 0 em tudo):
```
time="2026-12-23T07:39:01Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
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

Finished in 0.29637 seconds (files took 1.29 seconds to load)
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
D1_EMAIL_TO=al.dickinson@hills-cole.example
D1_EMAIL_SUBJECT="Your Wine Report is Ready for Download!"
D1_DIAGNOSTICO=FIM (transação revertida)
```
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-23T07:39:07Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-23T07:39:09.560Z"}
--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---
=> Booting Puma
=> Rails 7.1.6 application starting in test 
=> Run `bin/rails server --help` for more startup options
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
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
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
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
time="2026-12-23T07:39:11Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <top (required)> at /app/config/environment.rb:5)
........../usr/local/bundle/gems/actionpack-7.1.6/lib/action_controller/metal/rendering.rb:207: warning: Status code :unprocessable_entity is deprecated and will be removed in a future version of Rack. Please use :unprocessable_content instead.
./usr/local/bundle/gems/actionpack-7.1.6/lib/action_controller/metal/rendering.rb:207: warning: Status code :unprocessable_entity is deprecated and will be removed in a future version of Rack. Please use :unprocessable_content instead.
.2026-12-23T07:39:13.660Z pid=149 tid=4n1 INFO: Sidekiq 7.3.9 connecting to Redis with options {:size=>10, :pool_name=>"internal", :url=>"redis://redis:6379/1"}
......PDF's built-in fonts have very limited support for internationalized text.
If you need full UTF-8 support, consider using an external font instead.

To disable this warning, add the following line to your code:
Prawn::Fonts::AFM.hide_m17n_warning = true
..........................................................................

1 deprecation warning total

Finished in 1.78 seconds (files took 1.49 seconds to load)
92 examples, 0 failures


Deprecation Warnings:

Rails 7.1 has deprecated the singular fixture_path in favour of an array.You should migrate to plural:


If you need more of the backtrace for any of these deprecations to
identify where to make the necessary changes, you can configure
`config.raise_errors_for_deprecations!`, and it will turn the
deprecation warnings into errors, giving you the full backtrace.
```
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 0 — 92 examples, 0 failures — `prova/rspec-falhas.json` gravado (30118 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.
- Protocolo D3 (Run #24) — reexecução 1 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Protocolo D3 (Run #24) — reexecução 2 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Protocolo D3 (Run #24) — reexecução 3 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Smoke (Etapa 6) — criação do usuário/wine de smoke: exit 0

Criação dos dados do smoke:
```
time="2026-12-23T07:39:25Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
SMOKE_USER_ID=129
SMOKE_WINE_ID=492
```
- Smoke (Etapa 6) — fluxos principais contra o app de prova: exit 0 (status por fluxo no log abaixo)

Smoke — status por fluxo:
```
time="2026-12-23T07:39:27Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
SMOKE_BOOT_PROPRIO_HEALTH=200
SMOKE_UP=500
SMOKE_HEALTH=200
SMOKE_RAIZ_SEM_SESSAO=302
SMOKE_LOGIN_PAGINA=200
SMOKE_LOGIN_POST=303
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
2026-12-23 07:39:29 +0000 Rack app ("GET /up" - (127.0.0.1)): #<ActionController::RoutingError: No route matches [GET] "/up">
--- puma do smoke: últimas 15 linhas ---
=> Run `bin/rails server --help` for more startup options
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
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
2026-12-23 07:39:29 +0000 Rack app ("GET /up" - (127.0.0.1)): #<ActionController::RoutingError: No route matches [GET] "/up">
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
time="2026-12-23T07:39:54Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEMO_START_HEALTH=200
DEMO_START_TENTATIVAS=2
DEMO_START_TEMPO_PORTA_S=2
DEMO_START_PORTA_ANTES_DO_SETUP=sim
DEMO_START_ERRO_TAGGED=nao
DEMO_START_HEALTH_DIRETO=308
DEMO_START_PIDFILE=presente
DEMO_START_SETUP_PRE=ok
ESPERA_WORKER=pronto
DEMO_START_WORKER_PRONTO=sim
DEMO_START_RSS_PUMA_KB=159936
DEMO_START_RSS_SIDEKIQ_KB=147316
DEMO_START_RSS_TOTAL_KB=307252
DEMO_START_RSS_LIMITE_512MB_KB=524288
DEMO_START_PROCESSO_VIVO=sim
JOB_SIDEKIQ_PROCESSOS=1
JOB_ENFILEIRADO_ID=2
JOB_STATUS_FINAL=completed
JOB_FILA=executado
DEMO_START_SIDEKIQ_VIVO=sim
DEMO_START_JOB_FILA=executado
DEMO_START_SETUP_STATUS=ok
DEMO_START_SUPERVISAO=derrubou-tudo
DEMO_START_ENCERRADO=sim
--- partida da demo: primeira exceção anunciada no log ---
*  Min threads: 5
*  Max threads: 5
*  Environment: production
*          PID: 405
Initial credential fetch failed: Aws::InstanceProfileCredentials::TokenRetrivalError
* Listening on http://0.0.0.0:3002
Use Ctrl-C to stop
I, [2026-12-23T07:39:56.405596 #405]  INFO -- : [2bce2413-b354-4da1-8e45-62fdc059709e] Started GET "/health" for 127.0.0.1 at 2026-12-23 07:39:56 +0000
I, [2026-12-23T07:39:56.439130 #405]  INFO -- : [2bce2413-b354-4da1-8e45-62fdc059709e] Processing by HealthChecksController#index as */*
I, [2026-12-23T07:39:56.441255 #405]  INFO -- : [2bce2413-b354-4da1-8e45-62fdc059709e] Completed 200 OK in 2ms (Views: 0.4ms | ActiveRecord: 0.0ms | Allocations: 499)
Initial credential fetch failed: Aws::InstanceProfileCredentials::TokenRetrivalError
2026-12-23T07:39:56.985Z pid=404 tid=3vk INFO: Booted Rails 7.1.6 application in production environment
2026-12-23T07:39:56.985Z pid=404 tid=3vk INFO: Running in ruby 3.3.0 (2023-12-25 revision 5124f9ac75) [x86_64-linux]
2026-12-23T07:39:56.985Z pid=404 tid=3vk INFO: See LICENSE and the LGPL-3.0 for licensing details.
2026-12-23T07:39:56.985Z pid=404 tid=3vk INFO: Upgrade to Sidekiq Pro for more features and support: https://sidekiq.org
2026-12-23T07:39:56.985Z pid=404 tid=3vk INFO: Sidekiq 7.3.9 connecting to Redis with options {:size=>10, :pool_name=>"internal", :url=>"redis://redis:6379/1"}
2026-12-23T07:39:56.987Z pid=404 tid=3vk INFO: Sidekiq 7.3.9 connecting to Redis with options {:size=>2, :pool_name=>"default", :url=>"redis://redis:6379/1"}
2026-12-23T07:39:57.139Z pid=404 tid=3vk INFO: Loading Schedule
2026-12-23T07:39:57.139Z pid=404 tid=3vk INFO: Schedule empty! Set Sidekiq.schedule
2026-12-23T07:39:57.139Z pid=404 tid=3vk INFO: Schedules Loaded
Initial credential fetch failed: Aws::InstanceProfileCredentials::TokenRetrivalError
PDF's built-in fonts have very limited support for internationalized text.
If you need full UTF-8 support, consider using an external font instead.

To disable this warning, add the following line to your code:
Prawn::Fonts::AFM.hide_m17n_warning = true
[demo] conta de demonstração pronta: demo@winerecommender.app
I, [2026-12-23T07:39:58.429705 #430]  INFO -- :   Rendered layout layouts/mailer.html.erb (Duration: 2.3ms | Allocations: 888)
E, [2026-12-23T07:39:58.535803 #430] ERROR -- : [resend] entrega recusada: HTTP 401 {"message":"API key is invalid","name":"validation_error","statusCode":401}
[demo] relatório de demonstração: #1 (completed)
--- partida da demo: últimas 20 linhas do log ---
I, [2026-12-23T07:39:58.429705 #430]  INFO -- :   Rendered layout layouts/mailer.html.erb (Duration: 2.3ms | Allocations: 888)
E, [2026-12-23T07:39:58.535803 #430] ERROR -- : [resend] entrega recusada: HTTP 401 {"message":"API key is invalid","name":"validation_error","statusCode":401}
[demo] relatório de demonstração: #1 (completed)
[demo-start] setup pós-boot concluído (banco preparado + dados da demo)
2026-12-23T07:40:04.002Z pid=404 tid=psc class=GenerateReportJob jid=a29ce868e061b6953ecb2819 INFO: start
PDF's built-in fonts have very limited support for internationalized text.
If you need full UTF-8 support, consider using an external font instead.

To disable this warning, add the following line to your code:
Prawn::Fonts::AFM.hide_m17n_warning = true
I, [2026-12-23T07:40:04.133248 #404]  INFO -- :   Rendered layout layouts/mailer.html.erb (Duration: 1.9ms | Allocations: 887)
E, [2026-12-23T07:40:04.183690 #404] ERROR -- : [resend] entrega recusada: HTTP 401 {"message":"API key is invalid","name":"validation_error","statusCode":401}
2026-12-23T07:40:04.184Z pid=404 tid=psc class=GenerateReportJob jid=a29ce868e061b6953ecb2819 elapsed=0.182 INFO: done
2026-12-23T07:40:07.036Z pid=404 tid=3vk INFO: Shutting down
2026-12-23T07:40:07.036Z pid=404 tid=3vk INFO: Terminating quiet threads for default capsule
2026-12-23T07:40:07.037Z pid=404 tid=ql0 INFO: Scheduler exiting...
2026-12-23T07:40:07.537Z pid=404 tid=qm4 INFO: Pausing to allow jobs to finish...
2026-12-23T07:40:08.538Z pid=404 tid=3vk INFO: Bye!
[demo-start] FATAL: o Sidekiq encerrou (exit 0) — derrubando o serviço pro Render reiniciar (fila morta em silêncio atrás de serviço Live é a falha que este desenho existe pra impedir)
- Gracefully stopping, waiting for requests to finish
```
- Partida real da demo (Run #31) — veredito do passo: sim (exige DEMO_START_HEALTH=200 + DEMO_START_PIDFILE=presente + DEMO_START_ERRO_TAGGED=nao + DEMO_START_HEALTH_DIRETO em {200, 308} — ambiente equivalente ao do Render desde a Run #33 — + DEMO_START_SIDEKIQ_VIVO=sim + DEMO_START_JOB_FILA=executado + DEMO_START_SETUP_STATUS=ok + DEMO_START_SUPERVISAO=derrubou-tudo + DEMO_START_PROCESSO_VIVO=sim + DEMO_START_ENCERRADO=sim, desde a Run #35; TEMPO_PORTA/RSS são medições registradas, não portões)
- Sondas autenticadas em produção (Run #37) — login + preferências + cadastros + recomendações/ficha, contra a partida real (porta 3003): exit 0 (medições no log abaixo)

Sondas autenticadas — medições e log:
```
time="2026-12-23T07:40:13Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
WEB_ASSETS_PRECOMPILE=ok
WEB_HEALTH=200
WEB_SETUP_STATUS=ok
WEB_SIGNIN_STATUS=200
WEB_TOKEN_LOGIN=presente
WEB_LOGIN_STATUS=303
WEB_RAIZ_STATUS=200
WEB_LOGIN=ok
WEB_DEMO_ID=6
WEB_PREF_EDIT_STATUS=500
WEB_PREF_CAMPOS=nao
WEB_PREF_FORM_ACTION=errado
WEB_PREF_TITULO=<title>We're sorry, but something went wrong (500)</title>
--- exceção da tela de preferências (log do servidor) ---
I, [2026-12-23T07:40:22.848788 #596]  INFO -- : [7c24cc96-e352-47a0-b47c-117e1e9fa007] Started GET "/user_preferences/6/edit" for 127.0.0.1 at 2026-12-23 07:40:22 +0000
[7c24cc96-e352-47a0-b47c-117e1e9fa007] ActionView::Template::Error (undefined method `preferences[grape_types]' for an instance of User):
WEB_CADASTRO_INVALIDO_STATUS=422
WEB_CADASTRO_INVALIDO_ERRO_VISIVEL=sim
WEB_CADASTRO_INVALIDO_MSG=confirmation doesn&#39;t match;Password is too short
WEB_CADASTRO_TESTE_STATUS=422
WEB_CADASTRO_TESTE_ERRO_VISIVEL=sim
WEB_CADASTRO_TESTE_MSG=Name can&#39;t be blank
WEB_CADASTRO_TESTE_MSG_NOME=sim
WEB_CADASTRO_VALIDO_STATUS=303
WEB_CADASTRO_VALIDO_RAIZ_STATUS=200
WEB_CADASTRO_VALIDO_ENTROU=sim
WEB_RECOMENDACOES_STATUS=200
WEB_RECOMENDACOES_PLACEHOLDER=ausente
WEB_RECOMENDACOES_PRECO=sim
WEB_VINHO_STATUS=200
WEB_VINHO_PLACEHOLDER=ausente
WEB_ENCERRADO=sim
--- partida das sondas web: últimas 15 linhas do log ---
I, [2026-12-23T07:40:23.550261 #596]  INFO -- : [e442b362-c555-49e9-b8f5-4cb4f5bb066e]   Rendered layout layouts/application.html.erb (Duration: 3.7ms | Allocations: 2943)
I, [2026-12-23T07:40:23.550399 #596]  INFO -- : [e442b362-c555-49e9-b8f5-4cb4f5bb066e] Completed 200 OK in 7ms (Views: 3.6ms | ActiveRecord: 1.3ms | Allocations: 4476)
I, [2026-12-23T07:40:25.238951 #596]  INFO -- : [8cc4105b-6590-41e9-9f9c-206f72087b39] Started GET "/wines/1" for 127.0.0.1 at 2026-12-23 07:40:25 +0000
I, [2026-12-23T07:40:25.239823 #596]  INFO -- : [8cc4105b-6590-41e9-9f9c-206f72087b39] Processing by WinesController#show as */*
I, [2026-12-23T07:40:25.239856 #596]  INFO -- : [8cc4105b-6590-41e9-9f9c-206f72087b39]   Parameters: {"id"=>"1"}
I, [2026-12-23T07:40:25.244972 #596]  INFO -- : [8cc4105b-6590-41e9-9f9c-206f72087b39]   Rendered layout layouts/application.html.erb (Duration: 2.8ms | Allocations: 1821)
I, [2026-12-23T07:40:25.245131 #596]  INFO -- : [8cc4105b-6590-41e9-9f9c-206f72087b39] Completed 200 OK in 5ms (Views: 3.1ms | ActiveRecord: 0.5ms | Allocations: 2650)
- Gracefully stopping, waiting for requests to finish
2026-12-23T07:40:25.248Z pid=595 tid=38n INFO: Shutting down
2026-12-23T07:40:25.248Z pid=595 tid=38n INFO: Terminating quiet threads for default capsule
Terminated
[demo-start] sinal de desligamento recebido — encerrando Puma e Sidekiq
2026-12-23T07:40:25.249Z pid=595 tid=pjf INFO: Scheduler exiting...
- Gracefully stopping, waiting for requests to finish
2026-12-23T07:40:25.750Z pid=595 tid=38n INFO: Bye!
```
- Sondas autenticadas em produção (Run #37) — veredito do passo: nao (exige WEB_LOGIN=ok + WEB_PREF_EDIT_STATUS=200 + WEB_PREF_CAMPOS=sim + WEB_PREF_FORM_ACTION=ok + WEB_CADASTRO_INVALIDO_STATUS=422 + WEB_CADASTRO_INVALIDO_ERRO_VISIVEL=sim + WEB_CADASTRO_TESTE_STATUS=422 + WEB_CADASTRO_TESTE_ERRO_VISIVEL=sim + WEB_CADASTRO_TESTE_MSG_NOME=sim + WEB_CADASTRO_VALIDO_ENTROU=sim + WEB_RECOMENDACOES_STATUS=200 + WEB_RECOMENDACOES_PLACEHOLDER=ausente + WEB_RECOMENDACOES_PRECO=sim + WEB_VINHO_PLACEHOLDER=ausente + WEB_ENCERRADO=sim)

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=0 (92 examples, 0 failures), smoke de produção=sim, partida da demo=sim, sondas autenticadas=nao. Diagnóstico nos logs acima.**
