# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 03:55:26
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50724432160
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 1

Últimas linhas do db:prepare:
```
time="2026-12-21T03:59:49Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
bin/rails aborted!
No Rakefile found (looking for: rakefile, Rakefile, rakefile.rb, Rakefile.rb)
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
time="2026-12-21T03:59:50Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=000
--- corpo da resposta /health ---

--- últimas linhas do puma ---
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

Últimas linhas do RSpec:
```
Failure/Error: require File.expand_path('../config/environment', __dir__)

LoadError:
  cannot load such file -- numo/narray
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# ./config/application.rb:7:in `<main>'
# ./config/environment.rb:2:in `require_relative'
# ./config/environment.rb:2:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# ./spec/rails_helper.rb:3:in `<main>'
# /usr/local/bundle/gems/bootsnap-1.27.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:33:in `require'
# /usr/local/bundle/gems/zeitwerk-2.8.3/lib/zeitwerk/core_ext/kernel.rb:34:in `require'
# ./spec/policies/wine_policy_spec.rb:1:in `<main>'
No examples found.


Finished in 0.00006 seconds (files took 0.59069 seconds to load)
0 examples, 0 failures, 11 errors occurred outside of examples

```

**Veredito: NÃO PROVADO nesta execução — HTTP=000, RSpec exit=1 (0 examples, 0 failures, 11 errors occurred outside of examples). Diagnóstico nos logs acima.**
