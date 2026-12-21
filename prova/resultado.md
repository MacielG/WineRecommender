# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 06:05:47
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50740184686
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 1

db:prepare — trecho decisivo (anúncio da exceção):
```
time="2026-12-21T06:10:08Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
bin/rails aborted!
Sprockets::Railtie::ManifestNeededError: Expected to find a manifest file in `app/assets/config/manifest.js` (Sprockets::Railtie::ManifestNeededError)
But did not, please create this file and use it to link any assets that need
to be rendered by your app:

Example:
  //= link_tree ../images
  //= link_directory ../javascripts .js
  //= link_directory ../stylesheets .css
and restart your server

For more information see: https://github.com/rails/sprockets/blob/070fc01947c111d35bb4c836e9bb71962a8e0595/UPGRADING.md#manifestjs
/app/config/environment.rb:5:in `<main>'
Tasks: TOP => db:prepare => db:load_config => environment
(See full trace by running task with --trace)
```

Últimas linhas do db:prepare:
```
bin/rails aborted!
Sprockets::Railtie::ManifestNeededError: Expected to find a manifest file in `app/assets/config/manifest.js` (Sprockets::Railtie::ManifestNeededError)
But did not, please create this file and use it to link any assets that need
to be rendered by your app:

Example:
  //= link_tree ../images
  //= link_directory ../javascripts .js
  //= link_directory ../stylesheets .css
and restart your server

For more information see: https://github.com/rails/sprockets/blob/070fc01947c111d35bb4c836e9bb71962a8e0595/UPGRADING.md#manifestjs
/app/config/environment.rb:5:in `<main>'
Tasks: TOP => db:prepare => db:load_config => environment
(See full trace by running task with --trace)
```
- Boot do servidor + GET /health: HTTP 000

Log do boot/HTTP:
```
time="2026-12-21T06:10:10Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000
--- corpo da resposta /health ---

--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---
=> Booting Puma
=> Rails 7.1.6 application starting in test 
=> Run `bin/rails server --help` for more startup options
Exiting
/usr/local/bundle/gems/sprockets-rails-3.5.2/lib/sprockets/railtie.rb:106:in `block in <class:Railtie>': Expected to find a manifest file in `app/assets/config/manifest.js` (Sprockets::Railtie::ManifestNeededError)
But did not, please create this file and use it to link any assets that need
to be rendered by your app:

Example:
  //= link_tree ../images
  //= link_directory ../javascripts .js
  //= link_directory ../stylesheets .css
and restart your server

For more information see: https://github.com/rails/sprockets/blob/070fc01947c111d35bb4c836e9bb71962a8e0595/UPGRADING.md#manifestjs
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `instance_exec'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `run'
	from /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:61:in `block in run_initializers'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:231:in `block in tsort_each'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:353:in `block (2 levels) in each_strongly_connected_component'
	from /usr/local/lib/ruby/3.3.0/tsort.rb:434:in `each_strongly_connected_component_from'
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
	from /usr/local/bundle/gems/rack-3.2.9/lib/rack/builder.rb:108:in `new_from_string'
	from /usr/local/bundle/gems/rack-3.2.9/lib/rack/builder.rb:97:in `load_file'
	from /usr/local/bundle/gems/rack-3.2.9/lib/rack/builder.rb:67:in `parse_file'
	from /usr/local/bundle/gems/rackup-2.3.1/lib/rackup/server.rb:354:in `build_app_and_options_from_config'
	from /usr/local/bundle/gems/rackup-2.3.1/lib/rackup/server.rb:263:in `app'
	from /usr/local/bundle/gems/rackup-2.3.1/lib/rackup/server.rb:424:in `wrapped_app'
	from /usr/local/bundle/gems/rackup-2.3.1/lib/rackup/server.rb:326:in `block in start'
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
time="2026-12-21T06:11:31Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"

An error occurred while loading ./spec/controllers/wines_controller_spec.rb.
Failure/Error: require File.expand_path('../config/environment', __dir__)

Sprockets::Railtie::ManifestNeededError:
  Expected to find a manifest file in `app/assets/config/manifest.js`
  But did not, please create this file and use it to link any assets that need
  to be rendered by your app:

  Example:
    //= link_tree ../images
    //= link_directory ../javascripts .js
    //= link_directory ../stylesheets .css
  and restart your server

  For more information see: https://github.com/rails/sprockets/blob/070fc01947c111d35bb4c836e9bb71962a8e0595/UPGRADING.md#manifestjs
# /usr/local/bundle/gems/sprockets-rails-3.5.2/lib/sprockets/railtie.rb:106:in `block in <class:Railtie>'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `instance_exec'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:32:in `run'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:61:in `block in run_initializers'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/initializable.rb:60:in `run_initializers'
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/application.rb:426:in `initialize!'
# ./config/environment.rb:5:in `<top (required)>'
# ./spec/rails_helper.rb:3:in `<top (required)>'
# ./spec/controllers/wines_controller_spec.rb:1:in `<top (required)>'

An error occurred while loading ./spec/jobs/generate_recommendations_job_spec.rb.
Failure/Error: require File.expand_path('../config/environment', __dir__)

FrozenError:
  can't modify frozen Array: ["/usr/local/bundle/gems/turbo-rails-2.0.23/app/channels", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/controllers", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/controllers/concerns", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/helpers", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/models", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/models/concerns", "/usr/local/bundle/gems/turbo-rails-2.0.23/app/jobs", "/usr/local/bundle/gems/importmap-rails-2.2.3/app/helpers", "/usr/local/bundle/gems/importmap-rails-2.2.3/app/controllers", "/usr/local/bundle/gems/actiontext-7.1.6/app/helpers", "/usr/local/bundle/gems/actiontext-7.1.6/app/models"]
# /usr/local/bundle/gems/railties-7.1.6/lib/rails/engine.rb:581:in `unshift'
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


Finished in 0.00007 seconds (files took 0.70925 seconds to load)
0 examples, 0 failures, 11 errors occurred outside of examples

```

**Veredito: NÃO PROVADO nesta execução — HTTP=000, RSpec exit=1 (0 examples, 0 failures, 11 errors occurred outside of examples). Diagnóstico nos logs acima.**
