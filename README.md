# Wine Recommender - Complete Ruby on Rails Application

Uma plataforma completa de recomendação de vinhos personalizada, desenvolvida com Ruby on Rails 7+, PostgreSQL e algoritmos de ML.

## 📋 Requisitos

- **Ruby**: 3.3.0 ou superior
- **Rails**: 7.1.0 ou superior
- **PostgreSQL**: 12 ou superior
- **Redis**: Para Sidekiq (jobs assíncronos)
- **Node.js**: 16+ (para assets)

## 🚀 Instalação e Setup

### 1. Clone o Repositório

```bash
git clone <seu-repositorio>
cd wine_recommender
```

### 2. Configure o Ambiente

```bash
# Copie o arquivo de exemplo
cp .env.example .env

# Edite o .env com suas configurações
nano .env
```

### 3. Instale as Dependências

```bash
# Instale as gems
bundle install

# Instale node modules
yarn install
```

### 4. Configure o Banco de Dados

```bash
# Crie o banco de dados
rails db:create

# Execute as migrações
rails db:migrate

# Popule com dados de exemplo
rails db:seed
```

### 5. Configure Sidekiq (Jobs Assíncronos)

```bash
# Abra um terminal separado e rode o Sidekiq
bundle exec sidekiq -c 5 -v
```

### 6. Inicie o Servidor

```bash
# Terminal principal
rails s
```

Acesse em: `http://localhost:3000`

## 🔐 Dados de Teste

Depois de rodar `rails db:seed`, os seguintes usuários estão disponíveis:

- **Email**: user1@example.com
- **Senha**: password123

(Adicionar mais usuários conforme necessário)

## 📐 Arquitetura

### Models

```
User
├── Recommendations
├── Wines
├── Reports
└── Wine Routes

Wine
├── Recommendations
└── Chemical Composition (JSONB)

Recommendation
├── User
└── Wine

Report
└── User

Winery
└── Geolocation

Wine Route
└── User
```

### Controllers

- **DashboardsController**: Dashboard principal
- **WinesController**: CRUD de vinhos, busca avançada
- **RecommendationsController**: Geração e listagem de recomendações
- **ReportsController**: Geração e download de relatórios (PDF/CSV)
- **UserPreferencesController**: Edição de preferências do usuário
- **WineriesController**: Listagem e detalhes de vinícolas
- **WineRoutesController**: Otimização de rotas para vinícolas

### Gems Principais

| Gem | Propósito |
|-----|-----------|
| **devise** | Autenticação de usuários |
| **pundit** | Autorização baseada em políticas |
| **httparty** | Integração com APIs externas |
| **chartkick** | Visualização de dados com gráficos |
| **prawn** | Geração de PDF |
| **sidekiq** | Jobs assíncronos |
| **geocoder** | Geolocalização de vinícolas |
| **bootstrap** | Framework CSS |
| **rspec-rails** | Testing framework |

## 🎯 Funcionalidades

### 1. **Autenticação de Usuários**
- Sign up, sign in, sign out com Devise
- Perfil do usuário com edição de preferências
- Preferências armazenadas como JSONB (tipos de uva, regiões, faixa de preço)

### 2. **Banco de Dados de Vinhos**
- CRUD completo para vinhos
- Busca avançada com filtros (preço, rating, região, tipo de uva)
- Dados de composição química (álcool, acidez, taninos, açúcar residual)

### 3. **Sistema de Recomendação**
- Algoritmo baseado em similaridade cosseno
- Recomendações geradas assincronamente com Sidekiq
- Email de notificação quando pronto
- Top 10 vinhos recomendados por usuário

### 4. **Dashboard Interativo**
- Estatísticas personalizadas (total explorado, rating médio)
- Gráficos com Google Charts:
  - Distribuição por tipo de uva
  - Distribuição por faixa de preço
  - Distribuição por região
- Lista de recomendações com scores e razões

### 5. **Exportação de Relatórios**
- PDF com tabela de recomendações (Prawn)
- CSV com dados exportáveis
- Armazenamento de relatórios gerados
- Jobs assíncronos para geração

### 6. **Otimização de Rotas**
- Cálculo de rotas otimizadas entre vinícolas próximas
- Integração com Geocoder para localização
- Algoritmo nearest-neighbor para otimização
- Cálculo de distância total e tempo estimado

### 7. **Autorização com Pundit**
- Usuários veem apenas suas próprias recomendações
- Usuários podem editar/deletar seus próprios vinhos
- Políticas de acesso granulares

## 🧪 Testes

Cobertura de testes > 80% com RSpec:

```bash
# Rodar todos os testes
bundle exec rspec

# Com cobertura
bundle exec rspec --format RspecJunitFormatter --out coverage.xml

# Teste específico
bundle exec rspec spec/models/user_spec.rb
```

### Testes Inclusos

- ✅ Models (User, Wine, Recommendation, Report, Winery, WineRoute)
- ✅ Controllers (Wines, Recommendations, Reports)
- ✅ Validações
- ✅ Associações
- ✅ Algoritmos de recomendação

## 📊 Algoritmo de Recomendação

O sistema usa **similaridade cosseno** para comparar:

1. **Vetor de preferência do usuário**:
   - Preço máximo (normalizado)
   - Rating mínimo (normalizado)
   - Perfil de sabor

2. **Vetor do vinho**:
   - Preço (normalizado)
   - Rating (normalizado)
   - Composição química (álcool, acidez, taninos)

3. **Fórmula**:
   ```
   similarity = (vec1 · vec2) / (||vec1|| × ||vec2||)
   ```

4. **Ranking**: Vinhos ordenados por score de similaridade

## 🌍 Deploy

### Heroku

```bash
# Instale Heroku CLI
brew tap heroku/brew && brew install heroku

# Faça login
heroku login

# Crie a aplicação
heroku create wine-recommender

# Configure variáveis de ambiente
heroku config:set RAILS_MASTER_KEY=$(cat config/master.key)
heroku config:set DB_HOST=your-database-host
# ... outras variáveis

# Deploy
git push heroku main

# Execute migrações
heroku run rails db:migrate
heroku run rails db:seed
```

### Render.com

```bash
# 1. Conecte seu GitHub
# 2. Crie novo Web Service
# 3. Configure:
# - Build Command: bundle install && rails assets:precompile
# - Start Command: bundle exec puma -t 5:5 -w 1 -b unix:///tmp/render-socket.sock -e $RAILS_ENV
# 4. Configure PostgreSQL como dependência
# 5. Deploy automático ao fazer push
```

### Docker (Alternativa)

```dockerfile
FROM ruby:3.3.0

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

CMD ["rails", "server", "-b", "0.0.0.0"]
```

## 📝 Variáveis de Ambiente

Veja `.env.example` para todas as variáveis necessárias:

```bash
# Database
DB_HOST, DB_PORT, DB_USERNAME, DB_PASSWORD

# Redis
REDIS_URL

# Mail
MAILER_FROM, SMTP_ADDRESS, SMTP_PORT, SMTP_USERNAME, SMTP_PASSWORD

# APIs Externas
VIVINO_API_KEY, GOOGLE_MAPS_API_KEY

# AWS S3
AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, AWS_BUCKET
```

## 🔧 Configuração de Email

### Desenvolvimento

```bash
# Instale letter_opener
gem "letter_opener"

# Emails são abertos automaticamente no navegador
```

### Produção

Configure SMTP no seu provedor:
- **Gmail**: Use App Passwords (2FA habilitado)
- **SendGrid**: Use chaves de API
- **Mailgun**: Configure domínio SMTP

## 📚 API Endpoints

```
GET  /                           # Dashboard
GET  /wines                      # Listar vinhos
GET  /wines/:id                  # Detalhes do vinho
POST /wines                      # Criar vinho
GET  /recommendations            # Listar recomendações
POST /recommendations            # Gerar recomendações
GET  /reports                    # Listar relatórios
POST /reports                    # Criar relatório
GET  /reports/:id                # Download relatório
GET  /wineries                   # Listar vinícolas
GET  /wine_routes                # Listar rotas
POST /wine_routes                # Gerar rota otimizada
GET  /user_preferences/:id/edit  # Editar preferências
```

## 🐛 Troubleshooting

### Erro: "PG::ConnectionBad"
```bash
# Verifique se PostgreSQL está rodando
brew services start postgresql

# Recrie o banco
rails db:drop db:create db:migrate
```

### Erro: "Redis connection refused"
```bash
# Inicie Redis
redis-server

# Ou use Homebrew
brew services start redis
```

### Sidekiq não processa jobs
```bash
# Verifique se está rodando em terminal separado
bundle exec sidekiq

# Verifique logs
tail -f log/sidekiq.log
```

### Testes falhando
```bash
# Prepare banco de testes
RAILS_ENV=test rails db:create db:migrate

# Rode testes
bundle exec rspec
```

## 📖 Estrutura de Diretórios

```
wine_recommender/
├── app/
│   ├── controllers/          # Controllers
│   ├── models/              # Models (User, Wine, etc)
│   ├── views/               # Views (ERB templates)
│   ├── jobs/                # Sidekiq jobs
│   ├── mailers/             # Action Mailers
│   └── policies/            # Pundit policies
├── config/
│   ├── database.yml         # Configuração PostgreSQL
│   ├── routes.rb            # Rotas da aplicação
│   ├── initializers/        # Configurações de gems
│   └── sidekiq.yml          # Configuração Sidekiq
├── db/
│   ├── migrate/             # Migrações
│   └── seeds.rb             # Dados iniciais
├── spec/
│   ├── models/              # Testes de models
│   ├── controllers/         # Testes de controllers
│   ├── factories/           # Factory Bot
│   └── spec_helper.rb       # Configuração RSpec
├── Gemfile                  # Dependências Ruby
├── .env.example             # Variáveis de ambiente
└── README.md               # Este arquivo
```

## 🤝 Contribuindo

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

MIT License - veja LICENSE.md para detalhes

## 👥 Autor

Desenvolvido como uma aplicação Rails full-stack completa com práticas modernas de desenvolvimento.

## 📞 Suporte

Para dúvidas ou problemas:
- Abra uma issue no GitHub
- Envie um email para support@wine-recommender.com

## 🎉 Features Futuras

- [ ] Integração com API real de vinhos (Vivino, Wine API)
- [ ] Análise de composição química com BioRuby
- [ ] Sistema de avaliações de usuários
- [ ] Social features (seguir amigos, compartilhar recomendações)
- [ ] Mobile app (React Native)
- [ ] Integração com Google Maps para visualização de rotas
- [ ] ML avançado com scikit-learn (via Python microservice)
- [ ] Sistema de notificações em tempo real com WebSockets
- [ ] Dashboard de admin para gerenciar vinhos e vinícolas

---

**Versão**: 1.0.0  
**Última atualização**: Dezembro 2024
