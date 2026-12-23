# Prova WineRecommender — resultado

- Data (UTC): 2026-12-23 07:12:06
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/51273423273
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5297 bytes).
- `db/schema.rb` idêntico ao já versionado nesta branch — nada a commitar.
- Defesa H (Run #23) — contagem pós-`db:prepare` (momento 1, com os seeds do prepare): exit 0

Contagem pós-prepare (momento 1 — a impressão digital do mecanismo: 50 wines dos seeds):
```
time="2026-12-23T07:15:36Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
ENTRADA_POS_PREPARE_WINES_TOTAL=50
ENTRADA_POS_PREPARE_PRECO_40_80=8
ENTRADA_POS_PREPARE_UVA_CABERNET_SAUVIGNON=6
ENTRADA_POS_PREPARE_SEARCH_CHATEAU=3
ENTRADA_POS_PREPARE_SEARCH_BORDEAUX=2
```
- Banco de teste recriado só do schema (`db:drop db:create db:schema:load`, depois do prepare e da captura do schema): exit 0
- Defesa H (Run #23) — contagem de entrada da suíte (momento 2, banco só do schema): exit 0 (seed do RSpec dos isolados: 20261221)

Contagem de entrada da suíte (momento 2 — esperado: 0 em tudo):
```
time="2026-12-23T07:15:39Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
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

Finished in 0.19891 seconds (files took 0.96116 seconds to load)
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
D1_EMAIL_TO=penni@douglas.test
D1_EMAIL_SUBJECT="Your Wine Report is Ready for Download!"
D1_DIAGNOSTICO=FIM (transação revertida)
```
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-23T07:15:43Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-23T07:15:45.147Z"}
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
time="2026-12-23T07:15:47Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <top (required)> at /app/config/environment.rb:5)
........../usr/local/bundle/gems/actionpack-7.1.6/lib/action_controller/metal/rendering.rb:207: warning: Status code :unprocessable_entity is deprecated and will be removed in a future version of Rack. Please use :unprocessable_content instead.
./usr/local/bundle/gems/actionpack-7.1.6/lib/action_controller/metal/rendering.rb:207: warning: Status code :unprocessable_entity is deprecated and will be removed in a future version of Rack. Please use :unprocessable_content instead.
.2026-12-23T07:15:48.707Z pid=149 tid=4n1 INFO: Sidekiq 7.3.9 connecting to Redis with options {:size=>10, :pool_name=>"internal", :url=>"redis://redis:6379/1"}
.......................................PDF's built-in fonts have very limited support for internationalized text.
If you need full UTF-8 support, consider using an external font instead.

To disable this warning, add the following line to your code:
Prawn::Fonts::AFM.hide_m17n_warning = true
.........................................

Deprecation Warnings:

Rails 7.1 has deprecated the singular fixture_path in favour of an array.You should migrate to plural:


If you need more of the backtrace for any of these deprecations to
identify where to make the necessary changes, you can configure
`config.raise_errors_for_deprecations!`, and it will turn the
deprecation warnings into errors, giving you the full backtrace.

1 deprecation warning total

Finished in 1.27 seconds (files took 1.15 seconds to load)
92 examples, 0 failures

```
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 0 — 92 examples, 0 failures — `prova/rspec-falhas.json` gravado (30117 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.
- Protocolo D3 (Run #24) — reexecução 1 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Protocolo D3 (Run #24) — reexecução 2 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Protocolo D3 (Run #24) — reexecução 3 de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit 0 — 1 example, 0 failures
- Smoke (Etapa 6) — criação do usuário/wine de smoke: exit 0

Criação dos dados do smoke:
```
time="2026-12-23T07:15:58Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:36)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
SMOKE_USER_ID=129
SMOKE_WINE_ID=492
```
- Smoke (Etapa 6) — fluxos principais contra o app de prova: exit 0 (status por fluxo no log abaixo)

Smoke — status por fluxo:
```
time="2026-12-23T07:15:59Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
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
2026-12-23 07:16:01 +0000 Rack app ("GET /up" - (127.0.0.1)): #<ActionController::RoutingError: No route matches [GET] "/up">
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
2026-12-23 07:16:01 +0000 Rack app ("GET /up" - (127.0.0.1)): #<ActionController::RoutingError: No route matches [GET] "/up">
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
time="2026-12-23T07:16:28Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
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
DEMO_START_RSS_PUMA_KB=159764
DEMO_START_RSS_SIDEKIQ_KB=147308
DEMO_START_RSS_TOTAL_KB=307072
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
Initial credential fetch failed: Aws::InstanceProfileCredentials::TokenRetrivalError
I, [2026-12-23T07:16:30.346384 #405]  INFO -- : [999aabb2-06af-4da6-93dd-e26caca408f8] Started GET "/health" for 127.0.0.1 at 2026-12-23 07:16:30 +0000
2026-12-23T07:16:30.352Z pid=404 tid=3vk INFO: Booted Rails 7.1.6 application in production environment
2026-12-23T07:16:30.352Z pid=404 tid=3vk INFO: Running in ruby 3.3.0 (2023-12-25 revision 5124f9ac75) [x86_64-linux]
2026-12-23T07:16:30.352Z pid=404 tid=3vk INFO: See LICENSE and the LGPL-3.0 for licensing details.
2026-12-23T07:16:30.352Z pid=404 tid=3vk INFO: Upgrade to Sidekiq Pro for more features and support: https://sidekiq.org
2026-12-23T07:16:30.352Z pid=404 tid=3vk INFO: Sidekiq 7.3.9 connecting to Redis with options {:size=>10, :pool_name=>"internal", :url=>"redis://redis:6379/1"}
2026-12-23T07:16:30.354Z pid=404 tid=3vk INFO: Sidekiq 7.3.9 connecting to Redis with options {:size=>2, :pool_name=>"default", :url=>"redis://redis:6379/1"}
I, [2026-12-23T07:16:30.376354 #405]  INFO -- : [999aabb2-06af-4da6-93dd-e26caca408f8] Processing by HealthChecksController#index as */*
I, [2026-12-23T07:16:30.377189 #405]  INFO -- : [999aabb2-06af-4da6-93dd-e26caca408f8] Completed 200 OK in 1ms (Views: 0.3ms | ActiveRecord: 0.0ms | Allocations: 499)
2026-12-23T07:16:30.484Z pid=404 tid=3vk INFO: Loading Schedule
2026-12-23T07:16:30.484Z pid=404 tid=3vk INFO: Schedule empty! Set Sidekiq.schedule
2026-12-23T07:16:30.484Z pid=404 tid=3vk INFO: Schedules Loaded
Initial credential fetch failed: Aws::InstanceProfileCredentials::TokenRetrivalError
PDF's built-in fonts have very limited support for internationalized text.
If you need full UTF-8 support, consider using an external font instead.

To disable this warning, add the following line to your code:
Prawn::Fonts::AFM.hide_m17n_warning = true
[demo] conta de demonstração pronta: demo@winerecommender.app
I, [2026-12-23T07:16:31.414013 #430]  INFO -- :   Rendered layout layouts/mailer.html.erb (Duration: 1.7ms | Allocations: 888)
E, [2026-12-23T07:16:31.533928 #430] ERROR -- : [resend] entrega recusada: HTTP 401 {"message":"API key is invalid","name":"validation_error","statusCode":401}
[demo] relatório de demonstração: #1 (completed)
--- partida da demo: últimas 20 linhas do log ---
I, [2026-12-23T07:16:31.414013 #430]  INFO -- :   Rendered layout layouts/mailer.html.erb (Duration: 1.7ms | Allocations: 888)
E, [2026-12-23T07:16:31.533928 #430] ERROR -- : [resend] entrega recusada: HTTP 401 {"message":"API key is invalid","name":"validation_error","statusCode":401}
[demo] relatório de demonstração: #1 (completed)
[demo-start] setup pós-boot concluído (banco preparado + dados da demo)
2026-12-23T07:16:35.082Z pid=404 tid=psc class=GenerateReportJob jid=dd0d0bfaceeccd8f1c6d7d9c INFO: start
PDF's built-in fonts have very limited support for internationalized text.
If you need full UTF-8 support, consider using an external font instead.

To disable this warning, add the following line to your code:
Prawn::Fonts::AFM.hide_m17n_warning = true
I, [2026-12-23T07:16:35.193828 #404]  INFO -- :   Rendered layout layouts/mailer.html.erb (Duration: 1.5ms | Allocations: 887)
E, [2026-12-23T07:16:35.256705 #404] ERROR -- : [resend] entrega recusada: HTTP 401 {"message":"API key is invalid","name":"validation_error","statusCode":401}
2026-12-23T07:16:35.257Z pid=404 tid=psc class=GenerateReportJob jid=dd0d0bfaceeccd8f1c6d7d9c elapsed=0.174 INFO: done
2026-12-23T07:16:38.112Z pid=404 tid=3vk INFO: Shutting down
2026-12-23T07:16:38.112Z pid=404 tid=3vk INFO: Terminating quiet threads for default capsule
2026-12-23T07:16:38.113Z pid=404 tid=ql0 INFO: Scheduler exiting...
2026-12-23T07:16:38.613Z pid=404 tid=qm4 INFO: Pausing to allow jobs to finish...
2026-12-23T07:16:39.614Z pid=404 tid=3vk INFO: Bye!
[demo-start] FATAL: o Sidekiq encerrou (exit 0) — derrubando o serviço pro Render reiniciar (fila morta em silêncio atrás de serviço Live é a falha que este desenho existe pra impedir)
- Gracefully stopping, waiting for requests to finish
```
- Partida real da demo (Run #31) — veredito do passo: sim (exige DEMO_START_HEALTH=200 + DEMO_START_PIDFILE=presente + DEMO_START_ERRO_TAGGED=nao + DEMO_START_HEALTH_DIRETO em {200, 308} — ambiente equivalente ao do Render desde a Run #33 — + DEMO_START_SIDEKIQ_VIVO=sim + DEMO_START_JOB_FILA=executado + DEMO_START_SETUP_STATUS=ok + DEMO_START_SUPERVISAO=derrubou-tudo + DEMO_START_PROCESSO_VIVO=sim + DEMO_START_ENCERRADO=sim, desde a Run #35; TEMPO_PORTA/RSS são medições registradas, não portões)
- Sondas autenticadas em produção (Run #37) — login + preferências + cadastros + recomendações/ficha, contra a partida real (porta 3003): exit 0 (medições no log abaixo)

Sondas autenticadas — medições e log:
```
time="2026-12-23T07:16:42Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
WEB_ASSETS_PRECOMPILE=ok
WEB_HEALTH=200
WEB_SETUP_STATUS=ok
WEB_SIGNIN_STATUS=200
WEB_SETCOOKIE=set-cookie: _wine_recommender_session=<valor>; path=/; secure; httponly; samesite=lax
WEB_JAR_BYTES=131
WEB_TOKEN_LOGIN=presente
WEB_LOGIN_STATUS=422
WEB_TOK_LEN=86
WEB_LOGIN_TITULO=<title>The change you wanted was rejected (422)</title>
WEB_JAR_DEMO_COOKIES=
WEB_LOGIN_META_STATUS=422
WEB_LOGIN_DIRETO_STATUS=422
WEB_LOGIN_HDR_STATUS=303
WEB_LOGIN_HDR_TITULO=
WEB_RAIZ_STATUS=302
WEB_LOGIN=falhou
WEB_DEMO_ID=6
WEB_PREF_EDIT_STATUS=302
WEB_PREF_CAMPOS=nao
WEB_PREF_FORM_ACTION=errado
WEB_CADASTRO_INVALIDO_STATUS=422
WEB_CADASTRO_INVALIDO_TITULO=<title>The change you wanted was rejected (422)</title>
WEB_CADASTRO_INVALIDO_ERRO_VISIVEL=nao
WEB_CADASTRO_INVALIDO_MSG=
WEB_CADASTRO_TESTE_STATUS=422
WEB_CADASTRO_TESTE_ERRO_VISIVEL=nao
WEB_CADASTRO_TESTE_MSG=
WEB_CADASTRO_TESTE_MSG_NOME=nao
WEB_CADASTRO_VALIDO_STATUS=422
WEB_CADASTRO_VALIDO_RAIZ_STATUS=302
WEB_CADASTRO_VALIDO_ENTROU=nao
WEB_RECOMENDACOES_STATUS=302
WEB_RECOMENDACOES_PLACEHOLDER=ausente
WEB_RECOMENDACOES_PRECO=nao
WEB_VINHO_STATUS=200
WEB_VINHO_PLACEHOLDER=ausente
WEB_ENCERRADO=sim
--- requisições de formulário no log do servidor (Run #39) ---
I, [2026-12-23T07:16:49.191453 #591]  INFO -- : [29aed1b9-8900-4267-ac83-58ab06753ae9] Started GET "/users/sign_in" for 127.0.0.1 at 2026-12-23 07:16:49 +0000
I, [2026-12-23T07:16:49.246911 #591]  INFO -- : [b22e7ac9-e8c0-4f3a-be54-a589034471bd] Started POST "/users/sign_in" for 127.0.0.1 at 2026-12-23 07:16:49 +0000
I, [2026-12-23T07:16:49.264232 #591]  INFO -- : [5603beba-df55-47e4-8101-16fabe2070f9] Started GET "/users/sign_in" for 127.0.0.1 at 2026-12-23 07:16:49 +0000
I, [2026-12-23T07:16:49.282218 #591]  INFO -- : [ee66c19f-69f1-4eb7-aec9-d3b0100ea9d7] Started POST "/users/sign_in" for 127.0.0.1 at 2026-12-23 07:16:49 +0000
I, [2026-12-23T07:16:49.295622 #591]  INFO -- : [a2792e4b-c039-49c0-8c79-dd151b774f3f] Started GET "/users/sign_in" for 127.0.0.1 at 2026-12-23 07:16:49 +0000
I, [2026-12-23T07:16:49.314270 #591]  INFO -- : [2489cfd4-d746-4618-ae8b-0f2e44b352bc] Started POST "/users/sign_in" for 127.0.0.1 at 2026-12-23 07:16:49 +0000
I, [2026-12-23T07:16:49.326295 #591]  INFO -- : [4ee01c04-8b52-459c-a8c8-14903f869776] Started POST "/users/sign_in" for 127.0.0.1 at 2026-12-23 07:16:49 +0000
I, [2026-12-23T07:16:50.996502 #591]  INFO -- : [5dd17ab0-50fb-410b-bdf1-1305e3bc2b70] Started GET "/users/sign_up" for 127.0.0.1 at 2026-12-23 07:16:50 +0000
I, [2026-12-23T07:16:51.011728 #591]  INFO -- : [53b393d4-0f59-4984-a07f-3b7a1d080817] Started POST "/users" for 127.0.0.1 at 2026-12-23 07:16:51 +0000
I, [2026-12-23T07:16:51.027098 #591]  INFO -- : [a7aae9fb-6caf-4a14-8dfc-1dc50c4af833] Started GET "/users/sign_up" for 127.0.0.1 at 2026-12-23 07:16:51 +0000
I, [2026-12-23T07:16:51.040559 #591]  INFO -- : [3c2b87e6-daa6-412d-9b58-859cd4c39e3b] Started POST "/users" for 127.0.0.1 at 2026-12-23 07:16:51 +0000
I, [2026-12-23T07:16:51.069929 #591]  INFO -- : [960a4f5f-6615-437a-bb3e-de527c275a85] Started GET "/users/sign_up" for 127.0.0.1 at 2026-12-23 07:16:51 +0000
I, [2026-12-23T07:16:49.247829 #591]  INFO -- : [b22e7ac9-e8c0-4f3a-be54-a589034471bd]   Parameters: {"authenticity_token"=>"[FILTERED]", "user"=>{"email"=>"demo@winerecommender.app", "password"=>"[FILTERED]"}}
W, [2026-12-23T07:16:49.248385 #591]  WARN -- : [b22e7ac9-e8c0-4f3a-be54-a589034471bd] Can't verify CSRF token authenticity.
[b22e7ac9-e8c0-4f3a-be54-a589034471bd] ActionController::InvalidAuthenticityToken (Can't verify CSRF token authenticity.):
[b22e7ac9-e8c0-4f3a-be54-a589034471bd] actionpack (7.1.6) lib/action_controller/metal/request_forgery_protection.rb:377:in `verify_authenticity_token'
I, [2026-12-23T07:16:49.283104 #591]  INFO -- : [ee66c19f-69f1-4eb7-aec9-d3b0100ea9d7]   Parameters: {"authenticity_token"=>"[FILTERED]", "user"=>{"email"=>"demo@winerecommender.app", "password"=>"[FILTERED]"}}
I, [2026-12-23T07:16:49.248695 #591]  INFO -- : [b22e7ac9-e8c0-4f3a-be54-a589034471bd] Completed 422 Unprocessable Content in 1ms (ActiveRecord: 0.0ms | Allocations: 362)
I, [2026-12-23T07:16:49.283830 #591]  INFO -- : [ee66c19f-69f1-4eb7-aec9-d3b0100ea9d7] Completed 422 Unprocessable Content in 1ms (ActiveRecord: 0.0ms | Allocations: 260)
I, [2026-12-23T07:16:49.316006 #591]  INFO -- : [2489cfd4-d746-4618-ae8b-0f2e44b352bc] Completed 422 Unprocessable Content in 1ms (ActiveRecord: 0.0ms | Allocations: 387)
I, [2026-12-23T07:16:51.012825 #591]  INFO -- : [53b393d4-0f59-4984-a07f-3b7a1d080817] Completed 422 Unprocessable Content in 0ms (ActiveRecord: 0.0ms | Allocations: 281)
I, [2026-12-23T07:16:51.041492 #591]  INFO -- : [3c2b87e6-daa6-412d-9b58-859cd4c39e3b] Completed 422 Unprocessable Content in 0ms (ActiveRecord: 0.0ms | Allocations: 255)
--- partida das sondas web: últimas 15 linhas do log ---
I, [2026-12-23T07:16:51.104771 #591]  INFO -- : [73f5d8ae-5cae-4c8e-ae8a-b5bdcda75321] Completed 401 Unauthorized in 0ms (ActiveRecord: 0.0ms | Allocations: 221)
I, [2026-12-23T07:16:52.405653 #591]  INFO -- : [5de97cce-2696-486f-8bd5-4270043369d1] Started GET "/wines/1" for 127.0.0.1 at 2026-12-23 07:16:52 +0000
I, [2026-12-23T07:16:52.406444 #591]  INFO -- : [5de97cce-2696-486f-8bd5-4270043369d1] Processing by WinesController#show as */*
I, [2026-12-23T07:16:52.406502 #591]  INFO -- : [5de97cce-2696-486f-8bd5-4270043369d1]   Parameters: {"id"=>"1"}
I, [2026-12-23T07:16:52.420167 #591]  INFO -- : [5de97cce-2696-486f-8bd5-4270043369d1]   Rendered layout layouts/application.html.erb (Duration: 2.3ms | Allocations: 1609)
I, [2026-12-23T07:16:52.420333 #591]  INFO -- : [5de97cce-2696-486f-8bd5-4270043369d1] Completed 200 OK in 14ms (Views: 2.8ms | ActiveRecord: 3.2ms | Allocations: 11580)
Terminated
[demo-start] sinal de desligamento recebido — encerrando Puma e Sidekiq
2026-12-23T07:16:52.424Z pid=590 tid=396 INFO: Shutting down
2026-12-23T07:16:52.424Z pid=590 tid=396 INFO: Terminating quiet threads for default capsule
- Gracefully stopping, waiting for requests to finish
2026-12-23T07:16:52.425Z pid=590 tid=pjq INFO: Scheduler exiting...
- Gracefully stopping, waiting for requests to finish
2026-12-23T07:16:52.925Z pid=590 tid=phq INFO: Pausing to allow jobs to finish...
2026-12-23T07:16:53.426Z pid=590 tid=396 INFO: Bye!
```
- Sondas autenticadas em produção (Run #37) — veredito do passo: nao (exige WEB_LOGIN=ok + WEB_PREF_EDIT_STATUS=200 + WEB_PREF_CAMPOS=sim + WEB_PREF_FORM_ACTION=ok + WEB_CADASTRO_INVALIDO_STATUS=422 + WEB_CADASTRO_INVALIDO_ERRO_VISIVEL=sim + WEB_CADASTRO_TESTE_STATUS=422 + WEB_CADASTRO_TESTE_ERRO_VISIVEL=sim + WEB_CADASTRO_TESTE_MSG_NOME=sim + WEB_CADASTRO_VALIDO_ENTROU=sim + WEB_RECOMENDACOES_STATUS=200 + WEB_RECOMENDACOES_PLACEHOLDER=ausente + WEB_RECOMENDACOES_PRECO=sim + WEB_VINHO_PLACEHOLDER=ausente + WEB_ENCERRADO=sim)

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=0 (92 examples, 0 failures), smoke de produção=sim, partida da demo=sim, sondas autenticadas=nao. Diagnóstico nos logs acima.**
