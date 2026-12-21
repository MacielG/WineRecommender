# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 08:59:57
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50765257944
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5246 bytes).
- `db/schema.rb` idêntico ao já versionado nesta branch — nada a commitar.
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-21T09:03:23Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-21T09:03:25.482Z"}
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
*          PID: 45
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
*          PID: 45
* Listening on http://0.0.0.0:3000
Use Ctrl-C to stop
```
- RSpec (spec/): exit 1 — 91 examples, 83 failures

RSpec — trecho decisivo (anúncio da exceção):
```

  1) WinesController GET #index assigns wines to @wines
     Failure/Error: expect(assigns(:wines)).not_to be_nil

     NoMethodError:
       assigns has been extracted to a gem. To continue using it,
               add `gem 'rails-controller-testing'` to your Gemfile.
     # ./spec/controllers/wines_controller_spec.rb:16:in `block (3 levels) in <top (required)>'

  2) WinesController GET #index filters wines by grape_type
     Failure/Error: expect(assigns(:wines).all? { |w| w.grape_type == grape }).to be_truthy

     NoMethodError:
       assigns has been extracted to a gem. To continue using it,
               add `gem 'rails-controller-testing'` to your Gemfile.
     # ./spec/controllers/wines_controller_spec.rb:25:in `block (3 levels) in <top (required)>'

  3) WinesController GET #show assigns wine to @wine
     Failure/Error: expect(assigns(:wine)).to eq(wine)

     NoMethodError:
       assigns has been extracted to a gem. To continue using it,
               add `gem 'rails-controller-testing'` to your Gemfile.
     # ./spec/controllers/wines_controller_spec.rb:37:in `block (3 levels) in <top (required)>'

  4) WinesController GET #new requires user to be signed in
     Failure/Error: get :new

     ActionController::UrlGenerationError:
       No route matches {:action=>"new", :controller=>"wines"}
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:35:in `block in process'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:104:in `catch'
     # /usr/local/bundle/gems/devise-4.9.4/lib/devise/test/controller_helpers.rb:104:in `_catch_warden'
```

Últimas linhas do RSpec:
```
rspec ./spec/models/user_spec.rb:12 # User associations 
rspec ./spec/models/user_spec.rb:13 # User associations 
rspec ./spec/models/user_spec.rb:14 # User associations 
rspec ./spec/models/user_spec.rb:18 # User#init_preferences initializes preferences with default values
rspec ./spec/models/user_spec.rb:47 # User#preferred_wines returns wines matching user preferences
rspec ./spec/models/user_spec.rb:58 # User#average_wine_rating calculates average rating of user wines
rspec ./spec/models/user_spec.rb:66 # User#average_wine_rating returns 0 for user with no wines
rspec ./spec/models/wine_spec.rb:5 # Wine validations 
rspec ./spec/models/wine_spec.rb:6 # Wine validations 
rspec ./spec/models/wine_spec.rb:7 # Wine validations 
rspec ./spec/models/wine_spec.rb:11 # Wine associations is expected to have many :recommendations
rspec ./spec/models/wine_spec.rb:21 # Wine.by_price_range returns wines within price range
rspec ./spec/models/wine_spec.rb:34 # Wine.by_grape_type returns wines by grape type
rspec ./spec/models/wine_spec.rb:61 # Wine.search searches by name
rspec ./spec/models/wine_spec.rb:67 # Wine.search searches by region
rspec ./spec/policies/recommendation_policy_spec.rb:14 # RecommendationPolicy permissions index? allows authenticated users to view recommendations
rspec ./spec/policies/recommendation_policy_spec.rb:24 # RecommendationPolicy permissions show? allows user to view own recommendations
rspec ./spec/policies/recommendation_policy_spec.rb:28 # RecommendationPolicy permissions show? denies viewing other user recommendations
rspec ./spec/policies/recommendation_policy_spec.rb:32 # RecommendationPolicy permissions show? denies unauthenticated users
rspec ./spec/policies/recommendation_policy_spec.rb:38 # RecommendationPolicy permissions create? allows authenticated users to create recommendations
rspec ./spec/policies/wine_policy_spec.rb:14 # WinePolicy permissions show? allows anyone to view wines
rspec ./spec/policies/wine_policy_spec.rb:22 # WinePolicy permissions index? allows anyone to view wine list
rspec ./spec/policies/wine_policy_spec.rb:29 # WinePolicy permissions create? allows authenticated users to create wines
rspec ./spec/policies/wine_policy_spec.rb:39 # WinePolicy permissions update? allows wine owner to update
rspec ./spec/policies/wine_policy_spec.rb:43 # WinePolicy permissions update? denies other users from updating
rspec ./spec/policies/wine_policy_spec.rb:47 # WinePolicy permissions update? denies unauthenticated users
rspec ./spec/policies/wine_policy_spec.rb:53 # WinePolicy permissions destroy? allows wine owner to delete
rspec ./spec/policies/wine_policy_spec.rb:57 # WinePolicy permissions destroy? denies other users from deleting
rspec ./spec/policies/wine_policy_spec.rb:61 # WinePolicy permissions destroy? denies unauthenticated users

```
- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit 1 — 91 examples, 83 failures — `prova/rspec-falhas.json` gravado (129957 bytes).
- `prova/rspec-falhas.json` commitado e enviado à branch prova-wine pela harness.

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=1 (91 examples, 83 failures). Diagnóstico nos logs acima.**
