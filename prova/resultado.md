# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 07:48:59
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50754416637
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 1

db:prepare — trecho decisivo (anúncio da exceção):
```
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:18)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
bin/rails aborted!
NoMethodError: undefined method `query_cache_enabled=' for class ActiveRecord::Base (NoMethodError)
/app/app/models/application_record.rb:1:in `<main>'
/app/app/models/user.rb:1:in `<main>'
/app/config/routes.rb:2:in `block in <main>'
/app/config/routes.rb:1:in `<main>'
/app/config/environment.rb:5:in `<main>'
Tasks: TOP => db:prepare => db:load_config => environment
(See full trace by running task with --trace)
```

Últimas linhas do db:prepare:
```
time="2026-12-21T07:52:09Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:18)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
bin/rails aborted!
NoMethodError: undefined method `query_cache_enabled=' for class ActiveRecord::Base (NoMethodError)
/app/app/models/application_record.rb:1:in `<main>'
/app/app/models/user.rb:1:in `<main>'
/app/config/routes.rb:2:in `block in <main>'
/app/config/routes.rb:1:in `<main>'
/app/config/environment.rb:5:in `<main>'
Tasks: TOP => db:prepare => db:load_config => environment
(See full trace by running task with --trace)
```
- `db/schema.rb`: db:prepare NÃO ficou verde (exit 1) — schema não gerado nesta execução. Item 16 segue pendente.
- Boot do servidor + GET /health: HTTP 000

Log do boot/HTTP:
```
time="2026-12-21T07:52:12Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000
--- corpo da resposta /health ---

--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---
=> Booting Puma
=> Rails 7.1.6 application starting in test 
=> Run `bin/rails server --help` for more startup options
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:18)
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <main> at /app/config/environment.rb:5)
Exiting
/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/dynamic_matchers.rb:22:in `method_missing': undefined method `query_cache_enabled=' for class ActiveRecord::Base (NoMethodError)
	from /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railtie.rb:292:in `block (3 levels) in <class:Railtie>'
	from /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railtie.rb:282:in `each'
	from /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railtie.rb:282:in `block (2 levels) in <class:Railtie>'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:97:in `class_eval'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:97:in `block in execute_hook'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:87:in `with_execution_control'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:92:in `execute_hook'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:78:in `block in run_load_hooks'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:77:in `each'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:77:in `run_load_hooks'
	from /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/base.rb:338:in `<module:ActiveRecord>'
	from /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/base.rb:15:in `<main>'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `block (2 levels) in replace_require'
	from /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
	from /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
	from /app/app/models/application_record.rb:1:in `<main>'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `block (2 levels) in replace_require'
	from /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
	from /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:26:in `require'
	from /app/app/models/user.rb:1:in `<main>'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `block (2 levels) in replace_require'
	from /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
	from /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:26:in `require'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/inflector/methods.rb:290:in `const_get'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/inflector/methods.rb:290:in `constantize'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/core_ext/string/inflections.rb:74:in `constantize'
	from /usr/local/bundle/gems/devise-4.9.4/lib/devise.rb:327:in `get'
	from /usr/local/bundle/gems/devise-4.9.4/lib/devise/mapping.rb:83:in `to'
	from /usr/local/bundle/gems/devise-4.9.4/lib/devise/mapping.rb:78:in `modules'
	from /usr/local/bundle/gems/devise-4.9.4/lib/devise/mapping.rb:95:in `routes'
--- puma: últimas 20 linhas ---
	from /usr/local/bundle/gems/rackup-2.3.1/lib/rackup/server.rb:326:in `block in start'
	from /usr/local/bundle/gems/rackup-2.3.1/lib/rackup/server.rb:382:in `handle_profiling'
	from /usr/local/bundle/gems/rackup-2.3.1/lib/rackup/server.rb:325:in `start'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/server/server_command.rb:38:in `start'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/server/server_command.rb:145:in `block in perform'
	from <internal:kernel>:90:in `tap'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/server/server_command.rb:136:in `perform'
	from /usr/local/bundle/gems/thor-1.5.0/lib/thor/command.rb:28:in `run'
	from /usr/local/bundle/gems/thor-1.5.0/lib/thor/invocation.rb:127:in `invoke_command'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/command/base.rb:178:in `invoke_command'
	from /usr/local/bundle/gems/thor-1.5.0/lib/thor.rb:538:in `dispatch'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/command/base.rb:73:in `perform'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:71:in `block in invoke'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:149:in `with_argv'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:69:in `invoke'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/commands.rb:18:in `<main>'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `block (2 levels) in replace_require'
	from /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
	from bin/rails:4:in `<main>'
```
- RSpec (spec/): exit 1 — 0 examples, 0 failures, 11 errors occurred outside of examples

RSpec — trecho decisivo (anúncio da exceção):
```
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from <top (required)> at /app/config/environment.rb:5)

An error occurred while loading ./spec/controllers/wines_controller_spec.rb.
Failure/Error:
  class ApplicationRecord < ActiveRecord::Base
    primary_abstract_class

NoMethodError:
  undefined method `query_cache_enabled=' for class ActiveRecord::Base
# /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/dynamic_matchers.rb:22:in `method_missing'
# /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railtie.rb:292:in `block (3 levels) in <class:Railtie>'
# /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railtie.rb:282:in `each'
# /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railtie.rb:282:in `block (2 levels) in <class:Railtie>'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:97:in `class_eval'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:97:in `block in execute_hook'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:87:in `with_execution_control'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:92:in `execute_hook'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:78:in `block in run_load_hooks'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:77:in `each'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/lazy_load_hooks.rb:77:in `run_load_hooks'
# /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/base.rb:338:in `<module:ActiveRecord>'
# /usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/base.rb:15:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# ./app/models/application_record.rb:1:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:26:in `require'
# ./app/models/user.rb:1:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:26:in `require'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/inflector/methods.rb:290:in `const_get'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/inflector/methods.rb:290:in `constantize'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/core_ext/string/inflections.rb:74:in `constantize'
```

Últimas linhas do RSpec:
```

An error occurred while loading ./spec/policies/wine_policy_spec.rb.
Failure/Error: require File.expand_path('../config/environment', __dir__)

FrozenError:
  can't modify frozen Array: ["/app/lib", "/app/app/policies", "/app/app/channels", "/app/app/controllers", "/app/app/helpers", "/app/app/jobs", "/app/app/mailers", "/app/app/models", "/usr/local/bundle/gems/devise-4.9.4/app/controllers", "/usr/local/bundle/gems/devise-4.9.4/app/helpers", "/usr/local/bundle/gems/devise-4.9.4/app/mailers", "/usr/local/bundle/gems/actionmailbox-7.1.6/app/controllers", "/usr/local/bundle/gems/actionmailbox-7.1.6/app/jobs", "/usr/local/bundle/gems/actionmailbox-7.1.6/app/models", "/usr/local/bundle/gems/activestorage-7.1.6/app/controllers", "/usr/local/bundle/gems/activestorage-7.1.6/app/controllers/concerns", "/usr/local/bundle/gems/activestorage-7.1.6/app/jobs", "/usr/local/bundle/gems/activestorage-7.1.6/app/models"]
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:580:in `unshift'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:580:in `block in <class:Engine>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `instance_exec'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `run'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:61:in `block in run_initializers'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:50:in `each'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:50:in `tsort_each_child'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:50:in `each'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:50:in `tsort_each_child'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:60:in `run_initializers'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/application.rb:426:in `initialize!'
# ./config/environment.rb:5:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# ./spec/rails_helper.rb:3:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# ./spec/policies/wine_policy_spec.rb:1:in `<main>'
No examples found.


Finished in 0.00012 seconds (files took 0.80604 seconds to load)
0 examples, 0 failures, 11 errors occurred outside of examples

```

**Veredito: NÃO PROVADO nesta execução — HTTP=000, RSpec exit=1 (0 examples, 0 failures, 11 errors occurred outside of examples). Diagnóstico nos logs acima.**
