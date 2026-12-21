# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 05:48:56
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50738059383
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 1

db:prepare — trecho decisivo (anúncio da exceção):
```
time="2026-12-21T05:53:50Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
bin/rails aborted!
KeyError: key not found: "DB_PORT" (KeyError)
Did you mean?  "DB_HOST"
/app/config/database.yml:25:in `fetch'
/app/config/database.yml:25:in `<main>'
/usr/local/bundle/gems/erb-6.1.0/lib/erb.rb:1065:in `eval'
/usr/local/bundle/gems/erb-6.1.0/lib/erb.rb:1065:in `result'
/usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/configuration_file.rb:48:in `render'
/usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/configuration_file.rb:22:in `parse'
/usr/local/bundle/gems/activesupport-7.1.6/lib/active_support/configuration_file.rb:18:in `parse'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/application/configuration.rb:425:in `load_database_yaml'
/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/tasks/database_tasks.rb:138:in `setup_initial_database_yaml'
/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railties/databases.rake:7:in `<main>'
/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railtie.rb:58:in `load'
/usr/local/bundle/gems/activerecord-7.1.6/lib/active_record/railtie.rb:58:in `block in <class:Railtie>'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:286:in `instance_exec'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:286:in `block in run_tasks_blocks'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:298:in `each'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:298:in `each_registered_block'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:286:in `run_tasks_blocks'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/application.rb:585:in `block in run_tasks_blocks'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/engine/railties.rb:15:in `each'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/engine/railties.rb:15:in `each'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/application.rb:585:in `run_tasks_blocks'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:471:in `load_tasks'
/app/Rakefile:6:in `<main>'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/rake/rake_command.rb:43:in `block in with_rake'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/rake/rake_command.rb:41:in `with_rake'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/rake/rake_command.rb:20:in `perform'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:156:in `invoke_rake'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:73:in `block in invoke'
```

Últimas linhas do db:prepare:
```
/usr/local/bundle/gems/railties-7.1.6/lib/rails/engine/railties.rb:15:in `each'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/application.rb:585:in `run_tasks_blocks'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:471:in `load_tasks'
/app/Rakefile:6:in `<main>'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/rake/rake_command.rb:43:in `block in with_rake'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/rake/rake_command.rb:41:in `with_rake'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands/rake/rake_command.rb:20:in `perform'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:156:in `invoke_rake'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:73:in `block in invoke'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:149:in `with_argv'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/command.rb:69:in `invoke'
/usr/local/bundle/gems/railties-7.1.6/lib/rails/commands.rb:18:in `<main>'
/usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
bin/rails:4:in `<main>'
(See full trace by running task with --trace)
```
- Boot do servidor + GET /health: HTTP 000

Log do boot/HTTP:
```
time="2026-12-21T05:53:53Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000
--- corpo da resposta /health ---

--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---
=> Booting Puma
=> Rails 7.1.6 application starting in test 
=> Run `bin/rails server --help` for more startup options
Exiting
/usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie/configuration.rb:109:in `method_missing': undefined method `view_component' for an instance of Rails::Application::Configuration (NoMethodError)
	from /app/config/environments/test.rb:69:in `block in <main>'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:257:in `instance_eval'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:257:in `configure'
	from /app/config/environments/test.rb:3:in `<main>'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `require'
	from /usr/local/lib/ruby/3.3.0/bundled_gems.rb:74:in `block (2 levels) in replace_require'
	from /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
	from /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:568:in `block (2 levels) in <class:Engine>'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:567:in `each'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:567:in `block in <class:Engine>'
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
	from config.ru:3:in `block (2 levels) in <main>'
	from /usr/local/bundle/gems/rack-3.2.9/lib/rack/builder.rb:108:in `eval'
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
time="2026-12-21T05:55:13Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"

An error occurred while loading ./spec/controllers/wines_controller_spec.rb.
Failure/Error: require File.expand_path('../config/environment', __dir__)

NoMethodError:
  undefined method `view_component' for an instance of Rails::Application::Configuration
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie/configuration.rb:109:in `method_missing'
# ./config/environments/test.rb:69:in `block in <main>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:257:in `instance_eval'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:257:in `configure'
# ./config/environments/test.rb:3:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:568:in `block (2 levels) in <class:Engine>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:567:in `each'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:567:in `block in <class:Engine>'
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

NoMethodError:
  undefined method `view_component' for an instance of Rails::Application::Configuration
```

Últimas linhas do RSpec:
```
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie/configuration.rb:109:in `method_missing'
# ./config/environments/test.rb:69:in `block in <main>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:257:in `instance_eval'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/railtie.rb:257:in `configure'
# ./config/environments/test.rb:3:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:568:in `block (2 levels) in <class:Engine>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:567:in `each'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:567:in `block in <class:Engine>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `instance_exec'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `run'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:61:in `block in run_initializers'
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


Finished in 0.00006 seconds (files took 0.83798 seconds to load)
0 examples, 0 failures, 11 errors occurred outside of examples

```

**Veredito: NÃO PROVADO nesta execução — HTTP=000, RSpec exit=1 (0 examples, 0 failures, 11 errors occurred outside of examples). Diagnóstico nos logs acima.**
