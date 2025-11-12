# Guia de Desenvolvimento - Wine Recommender

## 🚀 Começando o Desenvolvimento

### Setup Inicial

```bash
# 1. Clone o repositório
git clone <seu-repositorio>
cd wine_recommender

# 2. Configure environment variables
cp .env.example .env
nano .env

# 3. Instale as dependências
bundle install
yarn install

# 4. Configure o banco de dados
rails db:create db:migrate

# 5. Popule com dados de teste
rails db:seed

# 6. Inicie o servidor de desenvolvimento
rails s

# 7. Em outro terminal, inicie Sidekiq para jobs assíncronos
bundle exec sidekiq -c 5 -v

# 8. Acesse http://localhost:3000
```

### Parar o Servidor

```bash
# Ctrl+C no terminal do servidor Rails
# Ctrl+C no terminal do Sidekiq
```

## 📁 Estrutura do Projeto

```
wine_recommender/
├── app/
│   ├── controllers/          # Lógica HTTP
│   ├── models/              # Modelos ActiveRecord
│   ├── views/               # Templates ERB
│   ├── assets/              # CSS, JavaScript
│   ├── jobs/                # Sidekiq background jobs
│   ├── mailers/             # Email templates
│   └── policies/            # Pundit policies
├── config/
│   ├── routes.rb            # Rotas da aplicação
│   ├── database.yml         # Config PostgreSQL
│   ├── initializers/        # Configurações de gems
│   └── puma.rb              # Config do servidor
├── db/
│   ├── migrate/             # Migrações do banco
│   └── seeds.rb             # Dados iniciais
├── spec/                    # Testes RSpec
├── Gemfile                  # Dependências Ruby
├── README.md                # Documentação principal
└── DEPLOYMENT.md            # Guia de deploy
```

## 🔧 Comandos Úteis

### Rails Console

```bash
# Abra o console interativo
rails c

# Exemplos:
user = User.first
user.preferences
wine = Wine.find(1)
wine.to_vector
Recommendation.generate_for_user(user)
```

### Database

```bash
# Criar banco
rails db:create

# Executar migrações
rails db:migrate

# Reverter última migração
rails db:rollback

# Reset completo
rails db:drop db:create db:migrate

# Popular com seeds
rails db:seed

# Limpar dados (keep schema)
rails db:reset
```

### Testes

```bash
# Rodar todos os testes
bundle exec rspec

# Rodar arquivo específico
bundle exec rspec spec/models/user_spec.rb

# Rodar com coverage
bundle exec rspec --format RspecJunitFormatter

# Modo watch (executa ao modificar arquivo)
bundle exec rspec --format documentation --color --format SpecificationFormatter --out spec/latest_run.txt --watch

# Apenas testes que falharam
bundle exec rspec --only-failures
```

### Server

```bash
# Servidor development
rails s

# Servidor com hot reload
./bin/dev

# Servidor em background
rails s -d

# Com diferentes portas
rails s -p 3001
rails s -b 0.0.0.0  # Listen all interfaces
```

### Assets

```bash
# Precompile assets
rails assets:precompile

# Limpar assets compilados
rails assets:clobber

# Assets precompilados para produção
RAILS_ENV=production rails assets:precompile
```

### Gems

```bash
# Adicionar nova gem
bundle add devise

# Atualizar todas as gems
bundle update

# Listar gems instaladas
bundle list

# Verificar vulnerabilidades
bundle audit
```

## 🧪 Escrevendo Testes

### Estrutura de Um Teste

```ruby
# spec/models/wine_spec.rb
require 'rails_helper'

RSpec.describe Wine, type: :model do
  # Setup
  let(:wine) { create(:wine) }
  
  describe 'validations' do
    it { should validate_presence_of(:name) }
  end
  
  describe 'associations' do
    it { should have_many(:recommendations) }
  end
  
  describe '#to_vector' do
    it 'returns vector representation' do
      vector = wine.to_vector
      expect(vector).to be_an(Array)
    end
  end
end
```

### Factories (Factory Bot)

```ruby
# Definir factory
FactoryBot.define do
  factory :wine do
    name { Faker::Lorem.word }
    price { 50 }
  end
end

# Usar em testes
let(:wine) { create(:wine) }
let(:wines) { create_list(:wine, 5) }
```

### Testes de Controller

```ruby
# spec/controllers/wines_controller_spec.rb
require 'rails_helper'

RSpec.describe WinesController do
  let(:user) { create(:user) }
  let(:wine) { create(:wine) }
  
  describe 'GET #show' do
    it 'returns successful response' do
      get :show, params: { id: wine.id }
      expect(response).to be_successful
    end
  end
  
  describe 'POST #create' do
    context 'when signed in' do
      before { sign_in user }
      
      it 'creates wine' do
        expect {
          post :create, params: { wine: attributes_for(:wine) }
        }.to change(Wine, :count).by(1)
      end
    end
  end
end
```

## 🔍 Debugging

### Rails Logger

```ruby
# No controller
Rails.logger.info "User created: #{user.id}"
Rails.logger.debug "Debug info: #{some_var.inspect}"
Rails.logger.error "Error occurred: #{error.message}"

# No browser (development)
# Veja logs em real-time no console
```

### Byebug (Breakpoints)

```ruby
# Adicione nos controllers/models
require 'byebug'

def create
  byebug  # Execução para aqui
  @wine = Wine.create(wine_params)
end

# No console:
(byebug) @wine
(byebug) wine_params
(byebug) continue
```

### View Debugging

```erb
<!-- No template ERB -->
<%= debug(@wine) %>
<%= @wine.inspect %>

<!-- Inspection simples -->
<% puts "Wine: #{@wine.inspect}" %>
```

## 📝 Git Workflow

### Branches

```bash
# Feature branch
git checkout -b feature/wine-search

# Bug fix branch
git checkout -b bugfix/recommendation-score

# Fazer commits
git add .
git commit -m "Add wine search functionality"

# Push para remote
git push origin feature/wine-search

# Criar Pull Request no GitHub/GitLab
```

### Commit Messages

```bash
# Bom formato:
git commit -m "feat: add recommendation algorithm"
git commit -m "fix: handle nil wine ratings"
git commit -m "docs: update README with setup instructions"
git commit -m "test: add wine model tests"
git commit -m "refactor: extract vector calculation logic"

# Tipos: feat, fix, docs, test, refactor, chore, style
```

## 🚨 Debugging Common Issues

### Problema: "PG::ConnectionBad"

```bash
# Solução: Verify PostgreSQL is running
brew services list
brew services start postgresql

# Ou
psql -U postgres
# Se não conectar, reinstale
brew uninstall postgresql
brew install postgresql
```

### Problema: "Redis connection refused"

```bash
# Solução: Start Redis
redis-server

# Ou com Homebrew
brew services start redis

# Verifique:
redis-cli ping  # deve retornar PONG
```

### Problema: Sidekiq não processa jobs

```bash
# Verifique se está rodando
ps aux | grep sidekiq

# Veja fila
redis-cli
LLEN queue:default

# Reinicie Sidekiq
pkill -f sidekiq
bundle exec sidekiq -c 5 -v
```

### Problema: Migrations falhando

```bash
# Veja migrations pendentes
rails db:migrate:status

# Reset completo
rails db:drop
rails db:create
rails db:migrate
rails db:seed
```

### Problema: Tests falhando aleatoriamente

```bash
# Teste com seed específico
SEED=12345 rspec

# Rode N vezes
for i in {1..5}; do bundle exec rspec; done

# Verifique factories
bundle exec rspec spec/factories/
```

## 🎯 Convenções de Código

### Rails Best Practices

```ruby
# Prefer scope
scope :active, -> { where(active: true) }

# Use query methods
User.where(role: 'admin').includes(:wines)

# Avoid N+1 queries
@wines = Wine.includes(:recommendations).all

# Strong parameters
def wine_params
  params.require(:wine).permit(:name, :price, :rating)
end

# Validations
validates :email, presence: true, uniqueness: true
validates :price, numericality: { greater_than: 0 }

# Callbacks
after_save :update_cache
before_destroy :log_deletion

# Model extraction
module Searchable
  def self.search(query)
    where("name ILIKE ?", "%#{query}%")
  end
end
```

### Controller Best Practices

```ruby
class WinesController < ApplicationController
  before_action :set_wine, only: [:show, :edit]
  before_action :authenticate_user!, except: [:index, :show]
  
  def index
    authorize Wine  # Pundit
    @wines = Wine.includes(:recommendations)
  end
  
  def create
    @wine = current_user.wines.build(wine_params)
    authorize @wine
    
    if @wine.save
      redirect_to @wine, notice: 'Wine created'
    else
      render :new
    end
  end
  
  private
  
  def set_wine
    @wine = Wine.find(params[:id])
  end
  
  def wine_params
    params.require(:wine).permit(:name, :price, :rating)
  end
end
```

### View Best Practices

```erb
<!-- Usar partials -->
<%= render 'wine_card', wine: @wine %>

<!-- Usar helpers para lógica -->
<%= truncate(@wine.description, length: 100) %>
<%= number_to_currency(@wine.price) %>

<!-- Conditional rendering -->
<% if user_signed_in? %>
  <%= link_to 'Edit', edit_wine_path(@wine) %>
<% end %>

<!-- Loop eficiente -->
<% @wines.each do |wine| %>
  <div class="wine-card">
    <%= wine.name %>
  </div>
<% end %>
```

## 📚 Resources

- [Rails Guides](https://guides.rubyonrails.org/)
- [Ruby Docs](https://ruby-doc.org/)
- [PostgreSQL Docs](https://www.postgresql.org/docs/)
- [Devise Wiki](https://github.com/heartcombo/devise/wiki)
- [Pundit Docs](https://github.com/varvet/pundit)
- [RSpec Docs](https://rspec.info/)
- [Sidekiq Docs](https://sidekiq.org/)

## 💡 Tips & Tricks

### Rails Shortcuts

```bash
# Gerar um modelo completo
rails g model Wine name:string price:decimal --migration

# Gerar controller com ações
rails g controller Wines index show create --model=Wine

# Gerar migration
rails g migration AddRatingToWines rating:float

# Gerar factory
rails g factory Wine name:string price:decimal

# Gerar policy
rails g pundit:policy Wine
```

### Rápido Development

```ruby
# Use `pry` para debugging interativo
gem 'pry-rails'

# Use `web-console` no navegador
# Acesse console.log no sidebar da página

# Use `spring` para reloader rápido
# Automático em Rails 6+

# Use `annotate` para documentar modelos
# Adiciona schema como comentário
```

### Performance Tips

```ruby
# Selecione apenas colunas necessárias
User.select(:id, :name).where(active: true)

# Use counter caches
class User < ApplicationRecord
  has_many :wines, counter_cache: true
end

# Index para queries frequentes
class Wine < ApplicationRecord
  add_index :wines, [:user_id, :rating]
end

# Use caching estrategicamente
Rails.cache.fetch("wines:#{page}", expires_in: 1.hour) do
  Wine.all.page(page)
end
```

## 🔄 Workflow Diário

```bash
# Comece o dia
git pull origin main
bundle install
rails db:migrate
yarn install

# Crie sua branch
git checkout -b feature/sua-feature

# Desenvolva e teste
# ... código ...
bundle exec rspec

# Commit e push
git add .
git commit -m "feat: describe your feature"
git push origin feature/sua-feature

# Abra Pull Request
# ... GitHub/GitLab UI ...

# Após review e merge
git checkout main
git pull origin main

# Fim do dia
# Verifique se todos os testes passam
bundle exec rspec
```

---

Para dúvidas específicas sobre desenvolvimento, abra uma issue ou consulte a documentação oficial das gems utilizadas.
