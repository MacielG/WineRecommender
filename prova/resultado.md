# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 08:19:48
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50758956768
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 1

db:prepare — trecho decisivo (anúncio da exceção):
```
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:23)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
bin/rails aborted!
StandardError: An error has occurred, this and all later migrations canceled: (StandardError)

PG::DuplicateTable: ERROR:  relation "index_wine_routes_on_user_id" already exists
/app/db/migrate/20240101000006_create_wine_routes.rb:3:in `change'

Caused by:
ActiveRecord::StatementInvalid: PG::DuplicateTable: ERROR:  relation "index_wine_routes_on_user_id" already exists (ActiveRecord::StatementInvalid)
/app/db/migrate/20240101000006_create_wine_routes.rb:3:in `change'

Caused by:
PG::DuplicateTable: ERROR:  relation "index_wine_routes_on_user_id" already exists (PG::DuplicateTable)
/app/db/migrate/20240101000006_create_wine_routes.rb:3:in `change'
Tasks: TOP => db:prepare
(See full trace by running task with --trace)
Created database 'wine_recommender_test'
== 20240101000001 CreateUsers: migrating ======================================
-- create_table(:users)
   -> 0.0082s
== 20240101000001 CreateUsers: migrated (0.0083s) =============================

== 20240101000002 CreateWines: migrating ======================================
-- create_table(:wines)
   -> 0.0150s
-- add_foreign_key(:wines, :users, {:on_delete=>:nullify})
   -> 0.0033s
== 20240101000002 CreateWines: migrated (0.0184s) =============================

== 20240101000003 CreateRecommendations: migrating ============================
-- create_table(:recommendations)
   -> 0.0136s
```

Últimas linhas do db:prepare:
```
   -> 0.0136s
== 20240101000003 CreateRecommendations: migrated (0.0136s) ===================

== 20240101000004 CreateReports: migrating ====================================
-- create_table(:reports)
   -> 0.0096s
== 20240101000004 CreateReports: migrated (0.0097s) ===========================

== 20240101000005 CreateWineries: migrating ===================================
-- create_table(:wineries)
   -> 0.0085s
== 20240101000005 CreateWineries: migrated (0.0085s) ==========================

== 20240101000006 CreateWineRoutes: migrating =================================
-- create_table(:wine_routes)
```
- `db/schema.rb`: db:prepare NÃO ficou verde (exit 1) — schema não gerado nesta execução. Item 16 segue pendente.
- Boot do servidor + GET /health: HTTP 500

Log do boot/HTTP:
```
time="2026-12-21T08:24:19Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=500
--- corpo da resposta /health ---
Puma caught this error: /app/app/helpers/application_helper.rb:182: syntax error, unexpected string literal, expecting `do' or '{' or '('
      link_to "Share on Facebook", facebook_...
              ^
/app/app/helpers/application_helper.rb:185: syntax error, unexpected `end' (SyntaxError)
/usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require'
/usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `bl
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
*          PID: 33
* Listening on http://0.0.0.0:3000
Use Ctrl-C to stop
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-21 08:24:21 +0000 Rack app ("GET /health" - (127.0.0.1)): #<SyntaxError:"/app/app/helpers/application_helper.rb:182: syntax error, unexpected string literal, expecting `do' or '{' or '('\n      link_to \"Share on Facebook\", facebook_...\n              ^\n/app/app/helpers/application_helper.rb:185: syntax error, unexpected `end'">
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
*          PID: 33
* Listening on http://0.0.0.0:3000
Use Ctrl-C to stop
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/debug_exceptions.rb:43)
DEPRECATION WARNING: Setting action_dispatch.show_exceptions to false is deprecated. Set to :none instead. (called from rescue in call at /usr/local/bundle/gems/actionpack-7.1.6/lib/action_dispatch/middleware/show_exceptions.rb:39)
2026-12-21 08:24:21 +0000 Rack app ("GET /health" - (127.0.0.1)): #<SyntaxError:"/app/app/helpers/application_helper.rb:182: syntax error, unexpected string literal, expecting `do' or '{' or '('\n      link_to \"Share on Facebook\", facebook_...\n              ^\n/app/app/helpers/application_helper.rb:185: syntax error, unexpected `end'">
```
- RSpec (spec/): exit 1 — resumo não encontrado no log

RSpec — trecho decisivo (anúncio da exceção):
```

While loading ./spec/controllers/wines_controller_spec.rb a `raise SyntaxError` occurred, RSpec will now quit.
Failure/Error: require 'rspec/rails'

SyntaxError:
  --> /app/app/helpers/application_helper.rb
  unexpected string literal, expecting end-of-inputunexpected ',', expecting end-of-inputunexpected ',', ignoring itexpected an expression after `,`unexpected write targetunexpected label, expecting end-of-inputunexpected label, ignoring it
      1  module ApplicationHelper
  [0m  176    def share_buttons(title, url)
  [0m  180      content_tag :div, class: "share-buttons" do
  [0m> 181  [1;3m      link_to "Share on Twitter", twitter_url, target: "_blank", class: "btn btn-sm btn-info" +
  [0m> 182  [1;3m      link_to "Share on Facebook", facebook_url, target: "_blank", class: "btn btn-sm btn-primary"
  [0m  183      end
  [0m  184    end
  [0m  185  end
  [0m
  [1m/app/app/helpers/application_helper.rb:182: syntax error, unexpected string literal, expecting `do' or '{' or '(' ([1;4mSyntaxError[m[1m)[m
  [1m      link_to "Share on Facebook", facebook_...[m
  [1m              ^[m
  [1m/app/app/helpers/application_helper.rb:185: syntax error, unexpected `end'[m
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:26:in `require'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/inflector/methods.rb:290:in `const_get'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/inflector/methods.rb:290:in `constantize'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/core_ext/string/inflections.rb:74:in `constantize'
# /usr/local/bundle/gems/actionpack-7.1.6/lib/abstract_controller/helpers.rb:57:in `block in modules_for_helpers'
# /usr/local/bundle/gems/actionpack-7.1.6/lib/abstract_controller/helpers.rb:50:in `map!'
# /usr/local/bundle/gems/actionpack-7.1.6/lib/abstract_controller/helpers.rb:50:in `modules_for_helpers'
# /usr/local/bundle/gems/actionpack-7.1.6/lib/action_controller/metal/helpers.rb:106:in `modules_for_helpers'
# /usr/local/bundle/gems/actionpack-7.1.6/lib/abstract_controller/helpers.rb:212:in `helper'
# /usr/local/bundle/gems/actionpack-7.1.6/lib/action_controller/railties/helpers.rb:19:in `inherited'
# /usr/local/bundle/gems/actionview-7.1.6/lib/action_view/test_case.rb:16:in `<class:TestCase>'
# /usr/local/bundle/gems/actionview-7.1.6/lib/action_view/test_case.rb:15:in `<module:ActionView>'
```

Últimas linhas do RSpec:
```
        bin/rails db:migrate

You have 1 pending migration:

db/migrate/20240101000006_create_wine_routes.rb

While loading ./spec/jobs/generate_recommendations_job_spec.rb an `exit` / `raise SystemExit` occurred, RSpec will now quit.
Failure/Error: exit 1

SystemExit:
  exit
# ./spec/rails_helper.rb:12:in `exit'
# ./spec/rails_helper.rb:12:in `rescue in <main>'
# ./spec/rails_helper.rb:8:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# ./spec/jobs/generate_recommendations_job_spec.rb:1:in `<main>'
# ------------------
# --- Caused by: ---
# ActiveRecord::PendingMigrationError:
#   
#   
#   Migrations are pending. To resolve this issue, run:
#   
#           bin/rails db:migrate
#   
#   You have 1 pending migration:
#   
#   db/migrate/20240101000006_create_wine_routes.rb
#   /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/migration.rb:755:in `check_pending_migrations'
```

**Veredito: NÃO PROVADO nesta execução — HTTP=500, RSpec exit=1 (resumo não encontrado no log). Diagnóstico nos logs acima.**
