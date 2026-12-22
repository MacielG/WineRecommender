# Prova WineRecommender — resultado

- Data (UTC): 2026-12-22 00:35:26
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50936457389
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5297 bytes).
- `db/schema.rb` idêntico ao já versionado nesta branch — nada a commitar.
- Medição H (Run #22) — contagem de entrada após o `db:prepare`: exit 0 (seed do RSpec dos isolados: 20261221)

Contagem de entrada do H (banco de teste recém-preparado):
```
time="2026-12-22T00:39:39Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
ENTRADA_WINES_TOTAL=50
ENTRADA_PRECO_40_80=5
ENTRADA_UVA_CABERNET_SAUVIGNON=5
ENTRADA_SEARCH_CHATEAU=3
ENTRADA_SEARCH_BORDEAUX=1
```
- Medição H (Run #22) — 4 exemplos isolados (spec/models/wine_spec.rb:21/:34/:61/:67, --seed 20261221): exit 1 — 4 examples, 4 failures

Falhas/resumo dos 4 exemplos isolados do H:
```
Failures:

  1) Wine.search searches by name
     Failure/Error: expect(wines.count).to eq(1)

       expected: 1
            got: 4

       (compared using ==)
     # ./spec/models/wine_spec.rb:63:in `block (3 levels) in <top (required)>'

  2) Wine.search searches by region
     Failure/Error: expect(wines.count).to eq(1)

       expected: 1
            got: 2

       (compared using ==)
     # ./spec/models/wine_spec.rb:69:in `block (3 levels) in <top (required)>'

  3) Wine.by_grape_type returns wines by grape type
     Failure/Error: expect(wines.count).to eq(1)

       expected: 1
            got: 6

       (compared using ==)
     # ./spec/models/wine_spec.rb:36:in `block (3 levels) in <top (required)>'

  4) Wine.by_price_range returns wines within price range
     Failure/Error: expect(wines.count).to eq(1)

       expected: 1
            got: 6

       (compared using ==)
     # ./spec/models/wine_spec.rb:23:in `block (3 levels) in <top (required)>'

Deprecation Warnings:

Rails 7.1 has deprecated the singular fixture_path in favour of an array.You should migrate to plural:


If you need more of the backtrace for any of these deprecations to
identify where to make the necessary changes, you can configure
`config.raise_errors_for_deprecations!`, and it will turn the
deprecation warnings into errors, giving you the full backtrace.

1 deprecation warning total

Finished in 0.26344 seconds (files took 1.17 seconds to load)
4 examples, 4 failures

Failed examples:

rspec ./spec/models/wine_spec.rb:61 # Wine.search searches by name
rspec ./spec/models/wine_spec.rb:67 # Wine.search searches by region
rspec ./spec/models/wine_spec.rb:34 # Wine.by_grape_type returns wines by grape type
rspec ./spec/models/wine_spec.rb:21 # Wine.by_price_range returns wines within price range

Randomized with seed 20261221

```
- Medição F+G (Run #22) — diagnóstico do caminho PDF do GenerateReportJob fora do rescue: exit 0

Diagnóstico F+G (saída completa do rails runner):
```
time="2026-12-22T00:39:42Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
FG_DIAGNOSTICO=INICIO
FG_CENARIO=user_id=6 report_id=1 report_type=pdf recommendations=5
FG_REC[0]=wine_id=61 name="Nikki Barton" grape_type="Cabernet Sauvignon" region="Piedmont" price=97.0 rating=3.5 score=74.18 reason="Matches your preferred grape type"
FG_REC[1]=wine_id=64 name="Amb. Danita Davis" grape_type="Cabernet Sauvignon" region="Douro Valley" price=76.0 rating=3.3 score=71.84 reason="Matches your preferred grape type"
FG_REC[2]=wine_id=62 name="Quintin Christiansen" grape_type="Cabernet Franc" region="Oregon" price=92.0 rating=3.8 score=63.17 reason="Matches your preferred grape type"
FG_REC[3]=wine_id=60 name="Shayne Donnelly" grape_type="Pinot Grigio" region="Champagne" price=42.0 rating=4.3 score=60.75 reason="Matches your preferred grape type"
FG_REC[4]=wine_id=63 name="Raymundo Torphy" grape_type="Pinot Noir" region="Napa Valley" price=104.0 rating=3.1 score=51.47 reason="Matches your preferred grape type"
FG_FASE=JOB_PERFORM_COMPLETO:INICIO
FG_FASE=JOB_PERFORM_COMPLETO:OK
FG_JOB_RESULTADO=status=failed file_path=nil deliveries_delta=1
FG_JOB_ULTIMO_EMAIL=to=ellsworth.greenholt@bergstrom.example subject="Report Generation Failed"
FG_FASE=EXPORT_AS_PDF:INICIO
FG_FASE=EXPORT_AS_PDF:OK
FG_EXPORT_CLASSE=Prawn::Document
FG_FASE=RENDER:INICIO
FG_FASE=RENDER:OK
FG_RENDER_BYTES=16933 encoding=ASCII-8BIT prefixo="%PDF-1.3"
FG_FASE=FILE_WRITE:INICIO
FG_EXCECAO_FASE=FILE_WRITE
FG_EXCECAO_CLASSE=Encoding::UndefinedConversionError
FG_EXCECAO_MENSAGEM="\xFF" from ASCII-8BIT to UTF-8
FG_BACKTRACE[0]=/tmp/diagnostico-etapa2.rb:89:in `write'
FG_BACKTRACE[1]=/tmp/diagnostico-etapa2.rb:89:in `block (2 levels) in <main>'
FG_BACKTRACE[2]=/tmp/diagnostico-etapa2.rb:39:in `fg_phase'
FG_BACKTRACE[3]=/tmp/diagnostico-etapa2.rb:89:in `block in <main>'
FG_BACKTRACE[4]=/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/connection_adapters/abstract/transaction.rb:535:in `block in within_new_transaction'
FG_BACKTRACE[5]=/usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/concurrency/null_lock.rb:9:in `synchronize'
FG_BACKTRACE[6]=/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/connection_adapters/abstract/transaction.rb:532:in `within_new_transaction'
FG_BACKTRACE[7]=/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/connection_adapters/abstract/database_statements.rb:344:in `transaction'
FG_BACKTRACE[8]=/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/transactions.rb:212:in `transaction'
FG_BACKTRACE[9]=/tmp/diagnostico-etapa2.rb:55:in `<main>'
FG_BACKTRACE[10]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/runner/runner_command.rb:41:in `load'
FG_BACKTRACE[11]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/runner/runner_command.rb:41:in `block in perform'
FG_BACKTRACE[12]=/usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/execution_wrapper.rb:92:in `wrap'
FG_BACKTRACE[13]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/runner/runner_command.rb:40:in `perform'
FG_BACKTRACE[14]=/usr/local/bundle/gems/thor-1.5.0/lib/thor/command.rb:28:in `run'
FG_BACKTRACE[15]=/usr/local/bundle/gems/thor-1.5.0/lib/thor/invocation.rb:127:in `invoke_command'
FG_BACKTRACE[16]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/command/base.rb:178:in `invoke_command'
FG_BACKTRACE[17]=/usr/local/bundle/gems/thor-1.5.0/lib/thor.rb:538:in `dispatch'
FG_BACKTRACE[18]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/command/base.rb:73:in `perform'
FG_BACKTRACE[19]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:71:in `block in invoke'
FG_BACKTRACE[20]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:149:in `with_argv'
FG_BACKTRACE[21]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:69:in `invoke'
FG_BACKTRACE[22]=/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands.rb:18:in `<main>'
FG_BACKTRACE[23]=/usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require'
FG_BACKTRACE[24]=/usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `block (2 levels) in replace_require'
FG_BACKTRACE[25]=/usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
FG_BACKTRACE[26]=bin/rails:4:in `<main>'
FG_DIAGNOSTICO=FIM (transação revertida)
```
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-22T00:39:44Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-22T00:39:46.864Z"}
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
*          PID: 92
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
*          PID: 92
* Listening on http://0.0.0.0:3000
Use Ctrl-C to stop
```
- RSpec (spec/): exit 1 — 91 examples, 9 failures

RSpec — trecho decisivo (anúncio da exceção):
```

  1) GenerateReportJob#perform updates report status to processing
     Failure/Error:
       expect {
         GenerateReportJob.new.perform(report.id)
       }.to change { report.reload.status }.to('completed')

       expected `report.reload.status` to have changed to "completed", but is now "failed"
     # ./spec/jobs/generate_report_job_spec.rb:24:in `block (3 levels) in <main>'

  2) GenerateReportJob#perform when report type is PDF generates PDF file
     Failure/Error:
       expect {
         GenerateReportJob.new.perform(report.id)
       }.to change { report.reload.file_path }.from(nil)

       expected `report.reload.file_path` to have changed from nil, but did not change
     # ./spec/jobs/generate_report_job_spec.rb:53:in `block (4 levels) in <main>'

  3) Report validations is expected to validate that :report_type is either ‹"pdf"› or ‹"csv"›
     Failure/Error: it { should validate_inclusion_of(:report_type).in_array(%w(pdf csv)) }

       Expected Report to validate that :report_type is either ‹"pdf"› or
       ‹"csv"›, but this could not be proved.
         After setting :report_type to ‹"Shoulda::Matchers::ExampleClass"›, the
         matcher expected the Report to be invalid and to produce the
         validation error "is not included in the list" on :report_type. The
         record was indeed invalid, but it produced these validation errors
         instead:

         * user: ["must exist"]
         * user_id: ["can't be blank"]
         * report_type: ["Shoulda::Matchers::ExampleClass is not a valid report
```

Últimas linhas do RSpec:
```
       (compared using ==)
     # ./spec/models/wine_spec.rb:69:in `block (3 levels) in <main>'

Deprecation Warnings:

Rails 7.1 has deprecated the singular fixture_path in favour of an array.You should migrate to plural:


If you need more of the backtrace for any of these deprecations to
identify where to make the necessary changes, you can configure
`config.raise_errors_for_deprecations!`, and it will turn the
deprecation warnings into errors, giving you the full backtrace.

1 deprecation warning total

Finished in 1.76 seconds (files took 1.37 seconds to load)
91 examples, 9 failures

Failed examples:

rspec ./spec/jobs/generate_report_job_spec.rb:23 # GenerateReportJob#perform updates report status to processing
rspec ./spec/jobs/generate_report_job_spec.rb:52 # GenerateReportJob#perform when report type is PDF generates PDF file
rspec ./spec/models/report_spec.rb:10 # Report validations is expected to validate that :report_type is either ‹"pdf"› or ‹"csv"›
rspec ./spec/models/report_spec.rb:51 # Report#recommendations_data orders recommendations by score descending
rspec ./spec/models/user_spec.rb:7 # User validations is expected to validate that :email is case-sensitively unique
rspec ./spec/models/wine_spec.rb:21 # Wine.by_price_range returns wines within price range
rspec ./spec/models/wine_spec.rb:34 # Wine.by_grape_type returns wines by grape type
rspec ./spec/models/wine_spec.rb:61 # Wine.search searches by name
rspec ./spec/models/wine_spec.rb:67 # Wine.search searches by region

```
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 1 — 91 examples, 9 failures — `prova/rspec-falhas.json` gravado (34076 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=1 (91 examples, 9 failures). Diagnóstico nos logs acima.**
