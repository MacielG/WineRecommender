# Wine Recommender - Quick Start Guide

Uma aplicação completa de recomendação de vinhos com machine learning, pronta para desenvolvimento e produção.

## 📋 Pré-requisitos

Certifique-se de ter instalado:

- **Ruby 3.3.0+** - `ruby -v`
- **Rails 7.1.0+** - `rails -v`
- **PostgreSQL 12+** - `psql --version`
- **Redis 5+** - `redis-cli --version`
- **Node.js 16+** - `node -v`
- **Bundler** - `bundle -v`

## 🚀 Instalação Rápida (5 minutos)

### 1. Clonar/Extrair o Projeto

```bash
cd wine_recommender
```

### 2. Instalar Dependências

```bash
# Instalar Ruby gems
bundle install

# Instalar Node modules
yarn install
# ou
npm install
```

### 3. Configurar Banco de Dados

```bash
# Criar banco de dados
rails db:create

# Executar migrações
rails db:migrate

# Carregar dados de exemplo (50+ vinhos)
rails db:seed
```

### 4. Configurar Variáveis de Ambiente

```bash
# Arquivo .env já foi criado, mas revise se necessário
# Você pode customizar variáveis conforme sua máquina
cat .env
```

### 5. Iniciar a Aplicação

**Terminal 1 - Servidor Rails:**
```bash
rails s
# Acessa em: http://localhost:3000
```

**Terminal 2 - Sidekiq (Background Jobs):**
```bash
bundle exec sidekiq
```

## 🔐 Dados de Teste

Após `rails db:seed`, os seguintes usuários estão disponíveis:

```
Email: user1@example.com
Senha: password123
```

Adicione quantos usuários quiser (user2@example.com, user3@example.com, etc.)

## 📱 Principais Funcionalidades

### Autenticação
- Sign Up em `/users/sign_up`
- Sign In em `/users/sign_in`
- Editar preferências em `/user_preferences/edit`

### Recomendações
- Gerar recomendações (async com Sidekiq) em `/recommendations`
- Ver top 10 recomendações com scores

### Dashboard
- Visualizar estatísticas em `/`
- Gráficos de distribuição por tipo de uva
- Gráficos de distribuição por faixa de preço

### Vinhos
- Catálogo completo em `/wines`
- Filtrar por uva, região, preço
- Buscar por nome

### Relatórios
- Gerar PDF ou CSV em `/reports`
- Histórico de relatórios

### Rotas
- Otimizar rotas para vinícolas em `/wine_routes`
- Calcular distâncias e duração da viagem

## 🧪 Executar Testes

```bash
# Testes unitários e de integração
bundle exec rspec

# Com cobertura de código
bundle exec rspec --format=progress --order=defined --coverage

# Testes específicos
bundle exec rspec spec/models/wine_spec.rb
bundle exec rspec spec/controllers/wines_controller_spec.rb
```

## 🔍 Verificar Saúde da Aplicação

```bash
# Health check
curl http://localhost:3000/health
```

## 📊 Console Rails

Para fazer queries e testes rápidos:

```bash
rails console

# Exemplos:
User.all
Wine.count
Recommendation.generate_for_user(User.first)
```

## 🐛 Troubleshooting

### Erro: PostgreSQL não conecta
```bash
# Verificar se PostgreSQL está rodando
psql postgres

# Se não estiver rodando (macOS):
brew services start postgresql

# Se não estiver rodando (Linux):
sudo systemctl start postgresql
```

### Erro: Redis não conecta
```bash
# Verificar se Redis está rodando
redis-cli ping
# Deve retornar: PONG

# Se não estiver rodando:
redis-server
```

### Erro: Assets não compilam
```bash
rails assets:precompile
```

### Erro: Migrations falhando
```bash
# Reset do banco de dados (DEV ONLY!)
rails db:drop db:create db:migrate db:seed
```

### Sidekiq não processa jobs
```bash
# Verificar status do Sidekiq
bundle exec sidekiq -c 5 -v

# Limpar fila de trabalhos
rails r "Sidekiq::Queue.new.clear"
```

## 📧 Emails em Desenvolvimento

Emails são visualizados automaticamente no navegador usando `letter_opener`:

1. Gerar recomendações ou relatórios
2. Uma aba do navegador abre automaticamente com o email

## 📦 Gems Principais

| Gem | Propósito |
|-----|-----------|
| `rails` | Framework web |
| `devise` | Autenticação |
| `pundit` | Autorização |
| `sidekiq` | Background jobs |
| `prawn` | Geração de PDFs |
| `geocoder` | Geolocalização |
| `chartkick` | Gráficos |
| `bootstrap` | CSS Framework |
| `rspec-rails` | Testes |

## 🌍 Deployment (Heroku)

```bash
# Primeiro deploy
heroku create wine-recommender
heroku addons:create heroku-postgresql:hobby-dev
heroku addons:create heroku-redis:premium-0

# Configurar secrets
heroku config:set RAILS_MASTER_KEY=$(cat config/master.key)

# Deploy
git push heroku main

# Migrações
heroku run rails db:migrate db:seed
```

## 📚 Documentação Completa

- **DEVELOPMENT.md** - Guia detalhado para desenvolvimento local
- **ARCHITECTURE.md** - Arquitetura, modelos e fluxos
- **DEPLOYMENT.md** - Guia completo de deployment
- **PROJECT_SUMMARY.md** - Resumo executivo do projeto

## 🤝 Contribuindo

1. Crie uma branch: `git checkout -b feature/sua-feature`
2. Commit: `git commit -am 'Add nova feature'`
3. Push: `git push origin feature/sua-feature`
4. Abra um Pull Request

## ✨ Features Próximas

- [ ] Integração com Vivino API real
- [ ] Sistema de avaliações de usuários
- [ ] Social features (followers, compartilhamento)
- [ ] Admin dashboard
- [ ] WebSocket real-time
- [ ] Mobile app

## 📞 Suporte

Para questões técnicas:
1. Verifique `DEVELOPMENT.md`
2. Execute testes: `bundle exec rspec`
3. Verifique logs: `tail -f log/development.log`

## 📄 Licença

MIT License

---

**Versão**: 1.0.0  
**Status**: Production Ready ✅  
**Última atualização**: Dezembro 2024

Você está pronto para começar! Execute `rails s` e visite http://localhost:3000 🍷
