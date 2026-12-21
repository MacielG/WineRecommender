# Prova WineRecommender — resultado

- Data (UTC): 2026-12-21 08:32:58
- Execução: https://github.com/MacielG/WineRecommender/actions/runs/50761044003
- Branch: prova-wine

- Build da stack do app (`docker compose build`): exit 0
- Subida da harness (compose do app + compose.prova): exit 0
- `rails db:prepare` (RAILS_ENV=test): exit 0
- `db/schema.rb` gerado pelo db:prepare verde e copiado do contêiner (5246 bytes).
- `db/schema.rb` commitado e enviado à branch prova-wine pela harness.
- Boot do servidor + GET /health: HTTP 200

Log do boot/HTTP:
```
time="2026-12-21T08:37:48Z" level=warning msg="/home/runner/work/WineRecommender/WineRecommender/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
HTTP_STATUS=200
--- corpo da resposta /health ---
{"status":"ok","timestamp":"2026-12-21T08:37:50.280Z"}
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
- RSpec (spec/): exit 1 — 0 examples, 0 failures, 2 errors occurred outside of examples

RSpec — trecho decisivo (anúncio da exceção):
```
deprecation warnings into errors, giving you the full backtrace.

An error occurred while loading ./spec/policies/recommendation_policy_spec.rb.
Failure/Error:
      permissions :index? do
        it 'allows authenticated users to view recommendations' do
          expect(subject).to permit(user, Recommendation)
        end
  
        it 'denies unauthenticated users' do
          expect(subject).not_to permit(nil, Recommendation)
        end
      end

NoMethodError:
  undefined method `permissions' for class RSpec::ExampleGroups::RecommendationPolicy::Permissions
# ./spec/policies/recommendation_policy_spec.rb:13:in `block (2 levels) in <main>'
# ./spec/policies/recommendation_policy_spec.rb:12:in `block in <main>'
# ./spec/policies/recommendation_policy_spec.rb:3:in `<main>'

An error occurred while loading ./spec/policies/wine_policy_spec.rb.
Failure/Error:
  permissions :show? do
    it 'allows anyone to view wines' do
      expect(subject).to permit(user, wine)
      expect(subject).to permit(other_user, wine)
      expect(subject).to permit(nil, wine)
    end
  end

NoMethodError:
  undefined method `permissions' for class RSpec::ExampleGroups::WinePolicy::Permissions
# ./spec/policies/wine_policy_spec.rb:13:in `block (2 levels) in <main>'
```

Últimas linhas do RSpec:
```
      end

NoMethodError:
  undefined method `permissions' for class RSpec::ExampleGroups::RecommendationPolicy::Permissions
# ./spec/policies/recommendation_policy_spec.rb:13:in `block (2 levels) in <main>'
# ./spec/policies/recommendation_policy_spec.rb:12:in `block in <main>'
# ./spec/policies/recommendation_policy_spec.rb:3:in `<main>'

An error occurred while loading ./spec/policies/wine_policy_spec.rb.
Failure/Error:
  permissions :show? do
    it 'allows anyone to view wines' do
      expect(subject).to permit(user, wine)
      expect(subject).to permit(other_user, wine)
      expect(subject).to permit(nil, wine)
    end
  end

NoMethodError:
  undefined method `permissions' for class RSpec::ExampleGroups::WinePolicy::Permissions
# ./spec/policies/wine_policy_spec.rb:13:in `block (2 levels) in <main>'
# ./spec/policies/wine_policy_spec.rb:12:in `block in <main>'
# ./spec/policies/wine_policy_spec.rb:3:in `<main>'


1 deprecation warning total

Finished in 0.0001 seconds (files took 1.48 seconds to load)
0 examples, 0 failures, 2 errors occurred outside of examples

```

**Veredito: NÃO PROVADO nesta execução — HTTP=200, RSpec exit=1 (0 examples, 0 failures, 2 errors occurred outside of examples). Diagnóstico nos logs acima.**
