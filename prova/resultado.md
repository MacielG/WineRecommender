# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 22:37:38
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50916241834
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5297 bytes).
- `db/schema.rb` idêntico ao já versionado nesta branch — nada a commitar.
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-21T22:41:00Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-21T22:41:02.535Z"}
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
*          PID: 44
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
*          PID: 44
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
     # ./spec/models/wine_spec.rb:63:in `block (3 levels) in <main>'

  9) Wine.search searches by region
     Failure/Error: expect(wines.count).to eq(1)

       expected: 1
            got: 2

       (compared using ==)
     # ./spec/models/wine_spec.rb:69:in `block (3 levels) in <main>'

1 deprecation warning total

Finished in 1.66 seconds (files took 1.15 seconds to load)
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
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 1 — 91 examples, 9 failures — `prova/rspec-falhas.json` gravado (34083 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=1 (91 examples, 9 failures). Diagnóstico nos logs acima.**
