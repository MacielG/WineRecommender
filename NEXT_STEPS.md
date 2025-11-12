# Wine Recommender - Próximas Etapas

Este documento detalha os passos necessários para colocar o projeto em funcionamento e pronto para produção.

## ✅ Checklist de Implementação

### Fase 1: Setup Local (Essencial)

- [ ] **Ruby & Rails Setup**
  ```bash
  ruby -v  # Deve ser 3.3.0+
  rails -v # Deve ser 7.1.0+
  ```

- [ ] **Instalar Dependências**
  ```bash
  bundle install
  yarn install
  ```

- [ ] **PostgreSQL**
  - Verificar instalação: `psql --version`
  - Criar banco: `rails db:create`
  - Executar migrações: `rails db:migrate`
  - Carregar seeds: `rails db:seed`

- [ ] **Redis**
  - Verificar instalação: `redis-cli ping`
  - Se não instalado em macOS: `brew install redis && brew services start redis`
  - Se não instalado em Linux: `sudo apt-get install redis-server && sudo systemctl start redis`
  - Se não instalado em Windows: Usar Redis Docker ou WSL

- [ ] **Testar Aplicação**
  ```bash
  # Terminal 1
  rails s
  
  # Terminal 2
  bundle exec sidekiq
  ```
  Acessar http://localhost:3000

### Fase 2: Validação (Recomendado)

- [ ] **Executar Testes**
  ```bash
  bundle exec rspec --coverage
  ```
  Meta: Cobertura > 80%

- [ ] **Validar Modelos**
  ```bash
  rails console
  User.count
  Wine.count
  Recommendation.count
  ```

- [ ] **Testar Fluxo Completo**
  1. Fazer login com user1@example.com / password123
  2. Acessar preferences e configurar
  3. Gerar recomendações
  4. Gerar relatório PDF/CSV
  5. Ver recomendações na dashboard

### Fase 3: Configuração para Produção (Importante)

- [ ] **Gerar Rails Master Key**
  ```bash
  RAILS_ENV=production rails credentials:edit
  ```
  Isso cria: `config/credentials.yml.enc` e `config/master.key`

- [ ] **Configurar Variáveis de Ambiente**
  Criar arquivo `.env.production`:
  ```bash
  RAILS_ENV=production
  RAILS_LOG_LEVEL=info
  
  # Database
  DB_HOST=seu-host.rds.amazonaws.com
  DB_USERNAME=admin
  DB_PASSWORD=sua_senha_segura
  
  # Redis (use serviço gerenciado)
  REDIS_URL=redis://<seu-redis>:6379/1
  
  # Email
  SMTP_ADDRESS=smtp.sendgrid.net
  SMTP_USERNAME=apikey
  SMTP_PASSWORD=sua_chave_sendgrid
  
  # AWS S3
  AWS_ACCESS_KEY_ID=seu_acesso
  AWS_SECRET_ACCESS_KEY=sua_chave
  AWS_BUCKET=wine-recommender-prod
  AWS_REGION=us-east-1
  
  # Secret
  SECRET_KEY_BASE=gerar_com_bundle_exec_rake_secret
  RAILS_MASTER_KEY=conteúdo_do_master_key
  ```

- [ ] **Adicionar Bootsnap ao Gemfile** (melhor performance)
  ```ruby
  gem 'bootsnap', '>= 1.4.4', require: false
  ```
  Depois: `bundle install`

### Fase 4: Deploy (Heroku ou Render)

#### Opção A: Heroku

- [ ] **Criar App Heroku**
  ```bash
  heroku login
  heroku create wine-recommender-app
  ```

- [ ] **Adicionar Addons**
  ```bash
  # PostgreSQL
  heroku addons:create heroku-postgresql:hobby-dev
  
  # Redis
  heroku addons:create heroku-redis:premium-0
  ```

- [ ] **Configurar Variáveis**
  ```bash
  heroku config:set RAILS_LOG_LEVEL=info
  heroku config:set RAILS_MASTER_KEY=$(cat config/master.key)
  heroku config:set SECRET_KEY_BASE=$(bundle exec rake secret)
  ```

- [ ] **Deploy**
  ```bash
  git push heroku main
  heroku run rails db:migrate
  heroku run rails db:seed
  ```

- [ ] **Verificar Logs**
  ```bash
  heroku logs --tail
  ```

#### Opção B: Render.com

- [ ] **Criar novo Web Service**
  - Conectar GitHub
  - Selecionar branch `main`
  - Runtime: Ruby 3.3.0
  - Build: `bundle install && bundle exec rake assets:precompile`
  - Start: `bundle exec puma -t 5:5 -p ${PORT:-3000}`

- [ ] **Adicionar PostgreSQL Database**
  - Copiar `DATABASE_URL` e adicionar como variável

- [ ] **Adicionar Redis**
  - Usar Render Redis ou self-hosted Redis

- [ ] **Deploy**
  - Render faz deploy automático ao fazer push para main

### Fase 5: Monitoramento & Segurança

- [ ] **Adicionar Sentry (Error Tracking)**
  ```ruby
  gem 'sentry-rails'
  gem 'sentry-sidekiq'
  ```
  
  Depois configurar em `config/initializers/sentry.rb`

- [ ] **Adicionar New Relic (Performance Monitoring)**
  ```ruby
  gem 'newrelic_rpm'
  ```

- [ ] **Backup de Banco de Dados**
  - Heroku: Usar `heroku pg:backups`
  - AWS RDS: Configurar backups automáticos
  - Render: Usar snapshots

- [ ] **SSL/TLS (HTTPS)**
  - Heroku/Render: Automático
  - Custom domain: Usar Let's Encrypt

### Fase 6: Otimizações

- [ ] **Caching**
  ```ruby
  # Em production.rb, já configurado para Redis
  config.cache_store = :redis_cache_store, {
    url: ENV['REDIS_URL']
  }
  ```

- [ ] **CDN para Assets**
  - Usar Cloudflare ou CloudFront

- [ ] **Compressão de Assets**
  ```ruby
  config.assets.gzip = true
  ```

- [ ] **Database Query Optimization**
  - Usar includes/joins para evitar N+1
  - Indexar colunas frequentemente consultadas

## 📋 Arquivo .env Completo para Produção

```env
# Environment
RAILS_ENV=production
RAILS_LOG_LEVEL=info

# Database
DB_HOST=seu-database-host.rds.amazonaws.com
DB_PORT=5432
DB_USERNAME=admin
DB_PASSWORD=sua_senha_muito_segura
DB_NAME=wine_recommender_prod

# Redis
REDIS_URL=redis://seu-redis-host:6379/1

# Mail (SendGrid recomendado para produção)
MAILER_FROM=noreply@wine-recommender.com
MAILER_HOST=wine-recommender.com
MAILER_PROTOCOL=https
SMTP_ADDRESS=smtp.sendgrid.net
SMTP_PORT=587
SMTP_USERNAME=apikey
SMTP_PASSWORD=SG.sua_chave_sendgrid_aqui

# AWS S3
AWS_ACCESS_KEY_ID=AKIA...
AWS_SECRET_ACCESS_KEY=sua_chave_secreta
AWS_BUCKET=wine-recommender-prod
AWS_REGION=us-east-1

# External APIs
VIVINO_API_KEY=sua_api_key_se_usar
GOOGLE_MAPS_API_KEY=sua_chave_google_maps

# Secrets
SECRET_KEY_BASE=saída_do_bundle_exec_rake_secret
RAILS_MASTER_KEY=conteúdo_completo_do_config/master.key

# Sidekiq
SIDEKIQ_CONCURRENCY=10
SIDEKIQ_TIMEOUT=30

# Sentry (error tracking)
SENTRY_DSN=sua_url_sentry

# New Relic (monitoring)
NEW_RELIC_LICENSE_KEY=sua_chave_new_relic
```

## 🔒 Dicas de Segurança

1. **Nunca commitar secrets**
   ```bash
   # .gitignore já cobre, mas confirme:
   echo "config/master.key" >> .gitignore
   ```

2. **Usar strong passwords**
   - Mínimo 12 caracteres
   - Incluir maiúsculas, minúsculas, números, símbolos

3. **Rate Limiting** (adicionar se necessário)
   ```ruby
   gem 'rack-attack'
   ```

4. **CORS** (se tiver API)
   ```ruby
   gem 'rack-cors'
   ```

5. **Security Headers** (já configurado em production.rb)

## 📊 Performance Targets

| Métrica | Target | Como Medir |
|---------|--------|-----------|
| Page Load | < 2s | DevTools Network |
| Database Query | < 100ms | Rails logs |
| Sidekiq Job | < 10s | Sidekiq Web UI |
| Asset Size | < 500KB | Network tab |
| Lighthouse Score | > 90 | lighthouse.dev |

## 📚 Recursos Úteis

- [Rails Guides](https://guides.rubyonrails.org/)
- [Devise Documentation](https://github.com/heartcombo/devise)
- [Pundit Authorization](https://github.com/varvet/pundit)
- [Sidekiq](https://sidekiq.org/)
- [Prawn PDF](https://prawnpdf.org/)
- [Heroku Documentation](https://devcenter.heroku.com/)
- [Render Documentation](https://render.com/docs)

## 🆘 Troubleshooting Comum

### Erro: "Could not find database"
```bash
rails db:create RAILS_ENV=production
```

### Erro: "Redis connection refused"
- Verificar se Redis está rodando
- Verificar REDIS_URL está correto

### Erro: "403 Forbidden S3"
- Verificar AWS credentials
- Verificar bucket name e região

### Erro: "Email delivery failed"
- Verificar SMTP credentials
- Verificar firewall bloqueia porta SMTP
- Testar com: `rails c -e production`

## ✨ Próximas Expansões

Após deployment bem-sucedido, considere:

1. **Integração com Vivino API** - Dados reais de vinhos
2. **Sistema de Reviews** - Usuários podem avaliar vinhos
3. **Social Features** - Seguir usuários, compartilhar recomendações
4. **Admin Dashboard** - Gerenciar usuários e conteúdo
5. **Mobile App** - React Native ou Flutter
6. **ML Avançado** - Integrar scikit-learn via microservice
7. **WebSocket Real-time** - Action Cable para live notifications

---

**Quando tudo estiver pronto:**
```bash
# Fazer commit
git add .
git commit -m "Production ready implementation"

# Deploy
git push heroku main
# ou
git push origin main  # para Render (auto-deploy)
```

**Status Final**: 🎉 Aplicação completa e em produção!
