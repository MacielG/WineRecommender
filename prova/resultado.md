# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 07:04:34
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50748066022
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 1

db:prepare — trecho decisivo (anúncio da exceção):
```
time="2026-12-21T07:07:40Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:18)
bin/rails aborted!
NoMethodError: undefined method `expire_auth_token_on_change=' for module Devise (NoMethodError)

  config.expire_auth_token_on_change = true
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/app/config/initializers/devise.rb:22:in `block in <main>'
/app/config/initializers/devise.rb:4:in `<main>'
/app/config/environment.rb:5:in `<main>'
Tasks: TOP => db:prepare => db:load_config => environment
(See full trace by running task with --trace)
```

Últimas linhas do db:prepare:
```
time="2026-12-21T07:07:40Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:18)
bin/rails aborted!
NoMethodError: undefined method `expire_auth_token_on_change=' for module Devise (NoMethodError)

  config.expire_auth_token_on_change = true
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/app/config/initializers/devise.rb:22:in `block in <main>'
/app/config/initializers/devise.rb:4:in `<main>'
/app/config/environment.rb:5:in `<main>'
Tasks: TOP => db:prepare => db:load_config => environment
(See full trace by running task with --trace)
```
- `db/schema.rb`: db:prepare NÃO ficou verde (exit 1) — schema não gerado nesta execução. Item 16 segue pendente.
- Boot do servidor + GET /health: HTTP 000

Log do boot/HTTP:
```
time="2026-12-21T07:07:42Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000
--- corpo da resposta /health ---

--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---
=> Booting Puma
=> Rails 7.1.6 application starting in test 
=> Run `bin/rails server --help` for more startup options
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:18)
Exiting
/app/config/initializers/devise.rb:22:in `block in <main>': undefined method `expire_auth_token_on_change=' for module Devise (NoMethodError)

  config.expire_auth_token_on_change = true
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
	from /usr/local/bundle/gems/devise-4.9.4/lib/devise.rb:314:in `setup'
	from /app/config/initializers/devise.rb:4:in `<main>'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:690:in `load'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:690:in `block in load_config_initializer'
	from /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/notifications.rb:208:in `instrument'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:689:in `load_config_initializer'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:643:in `block (2 levels) in <class:Engine>'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:642:in `each'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:642:in `block in <class:Engine>'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `instance_exec'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `run'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:61:in `block in run_initializers'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:231:in `block in tsort_each'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:353:in `block (2 levels) in each_strongly_connected_component'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:425:in `block (2 levels) in each_strongly_connected_component_from'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:434:in `each_strongly_connected_component_from'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:424:in `block in each_strongly_connected_component_from'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:50:in `each'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:50:in `tsort_each_child'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:418:in `call'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:418:in `each_strongly_connected_component_from'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:352:in `block in each_strongly_connected_component'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:350:in `each'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:350:in `call'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:350:in `each_strongly_connected_component'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:229:in `tsort_each'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:208:in `tsort_each'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:60:in `run_initializers'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/application.rb:426:in `initialize!'
	from /app/config/environment.rb:5:in `<main>'
	from config.ru:3:in `require_relative'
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
DEPRECATION WARNING: `Rails.application.secrets` is deprecated in favor of `Rails.application.credentials` and will be removed in Rails 7.2. (called from block in <main> at /app/config/initializers/devise.rb:18)

An error occurred while loading ./spec/controllers/wines_controller_spec.rb.
Failure/Error: require File.expand_path('../config/environment', __dir__)

NoMethodError:
  undefined method `expire_auth_token_on_change=' for module Devise
# ./config/initializers/devise.rb:22:in `block in <main>'
# /usr/local/bundle/gems/devise-4.9.4/lib/devise.rb:314:in `setup'
# ./config/initializers/devise.rb:4:in `<main>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:690:in `load'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:690:in `block in load_config_initializer'
# /usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/notifications.rb:208:in `instrument'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:689:in `load_config_initializer'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:643:in `block (2 levels) in <class:Engine>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:642:in `each'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:642:in `block in <class:Engine>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `instance_exec'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `run'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:61:in `block in run_initializers'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:50:in `each'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:50:in `tsort_each_child'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:60:in `run_initializers'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/application.rb:426:in `initialize!'
# ./config/environment.rb:5:in `<top (required)>'
# ./spec/rails_helper.rb:3:in `<top (required)>'
# ./spec/controllers/wines_controller_spec.rb:1:in `<top (required)>'

An error occurred while loading ./spec/jobs/generate_recommendations_job_spec.rb.
Failure/Error: require File.expand_path('../config/environment', __dir__)

FrozenError:
  can't modify frozen Array: ["/usr/local/bundle/gems/turbo-rails-2.0.23/app/channels", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/controllers", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/controllers/concerns", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/helpers", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/models", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/models/concerns", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/jobs", "/usr/local/bundle/gems/importmap-rails-2.2.3/app/helpers", "/usr/local/bundle/gems/importmap-rails-2.2.3/app/controllers", "/usr/local/bundle/gems/actiontext-7.1.6/app/helpers", "/usr/local/bundle/gems/actiontext-7.1.6/app/models"]
```

Últimas linhas do RSpec:
```

An error occurred while loading ./spec/policies/wine_policy_spec.rb.
Failure/Error: require File.expand_path('../config/environment', __dir__)

FrozenError:
  can't modify frozen Array: ["/usr/local/bundle/gems/turbo-rails-2.0.23/app/channels", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/controllers", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/controllers/concerns", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/helpers", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/models", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/models/concerns", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/jobs", "/usr/local/bundle/gems/importmap-rails-2.2.3/app/helpers", "/usr/local/bundle/gems/importmap-rails-2.2.3/app/controllers", "/usr/local/bundle/gems/actiontext-7.1.6/app/helpers", "/usr/local/bundle/gems/actiontext-7.1.6/app/models"]
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:581:in `unshift'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:581:in `block in <class:Engine>'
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


Finished in 0.00006 seconds (files took 0.64417 seconds to load)
0 examples, 0 failures, 11 errors occurred outside of examples

```

**Veredito: NÃO PROVADO nesta execução — HTTP=000, RSpec exit=1 (0 examples, 0 failures, 11 errors occurred outside of examples). Diagnóstico nos logs acima.**
