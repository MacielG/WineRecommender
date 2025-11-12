# Guia de Deployment - Wine Recommender

## Opções de Deployment

Este guia cobre deployment em Heroku, Render.com e via Docker.

## 1. Deployment no Heroku

### Pré-requisitos

```bash
# Instale Heroku CLI
brew tap heroku/brew && brew install heroku

# Faça login
heroku login

# Instale o plugin de PostgreSQL
heroku plugins:install heroku-postgresql
```

### Passos

```bash
# 1. Crie a aplicação
heroku create wine-recommender

# 2. Adicione PostgreSQL
heroku addons:create heroku-postgresql:standard-0

# 3. Adicione Redis (para Sidekiq)
heroku addons:create heroku-redis:premium-0

# 4. Configure variáveis de ambiente
heroku config:set RAILS_MASTER_KEY=$(cat config/master.key)
heroku config:set MAILER_FROM=noreply@wine-recommender.com
heroku config:set MAILER_HOST=wine-recommender.herokuapp.com
heroku config:set MAILER_PROTOCOL=https
heroku config:set SMTP_ADDRESS=smtp.gmail.com
heroku config:set SMTP_PORT=587
heroku config:set SMTP_USERNAME=seu_email@gmail.com
heroku config:set SMTP_PASSWORD=sua_senha_app

# 5. Crie o Procfile (já incluído no projeto)
# Vérificar conteúdo: cat Procfile

# 6. Deploy
git push heroku main

# 7. Execute migrações
heroku run rails db:migrate
heroku run rails db:seed

# 8. Veja os logs
heroku logs --tail
```

### Configuração de Workers

```bash
# Escale dynos se necessário
heroku ps:scale worker=1    # 1 worker para Sidekiq
heroku ps:scale scheduler=1 # Scheduler opcional
```

### Health Check

```bash
# Visite seu app
heroku open

# Ou verifique via curl
curl https://wine-recommender.herokuapp.com/health
```

## 2. Deployment no Render.com

### Pré-requisitos

- Conta no Render.com
- Repositório GitHub conectado

### Passos

1. **Crie novo Web Service**
   - Conecte seu repositório GitHub
   - Selecione a branch `main`

2. **Configure Build e Start**
   - Build Command:
     ```
     bundle install && rails assets:precompile && rails db:migrate
     ```
   - Start Command:
     ```
     bundle exec puma -t 5:5 -w 1 -b unix:///tmp/render-socket.sock -e $RAILS_ENV
     ```

3. **Adicione Banco de Dados**
   - Crie novo PostgreSQL Database
   - Conecte ao Web Service

4. **Adicione Redis**
   - Crie novo Redis Server
   - Copie a URL

5. **Configure Variáveis de Ambiente**
   ```
   RAILS_ENV=production
   RAILS_MASTER_KEY=<seu-valor>
   REDIS_URL=<redis-url>
   DATABASE_URL=<postgres-url>
   MAILER_FROM=noreply@wine-recommender.com
   MAILER_HOST=<seu-dominio>.onrender.com
   MAILER_PROTOCOL=https
   SMTP_ADDRESS=smtp.gmail.com
   SMTP_PORT=587
   SMTP_USERNAME=seu_email@gmail.com
   SMTP_PASSWORD=sua_senha_app
   ```

6. **Deploy automático**
   - Cada push em `main` faz deploy automático

7. **Crie Worker (Sidekiq)**
   - Novo Background Worker
   - Build Command: `bundle install`
   - Start Command: `bundle exec sidekiq -c 5 -v`
   - Mesmas variáveis de ambiente

## 3. Deployment com Docker

### Pré-requisitos

```bash
# Instale Docker e Docker Compose
brew install docker docker-compose
```

### Desenvolvimento Local com Docker

```bash
# Inicie todos os serviços
docker-compose up -d

# Execute migrações
docker-compose exec web rails db:create db:migrate db:seed

# Acesse em http://localhost:3000

# Veja logs
docker-compose logs -f web

# Pare os serviços
docker-compose down
```

### Deploy em Servidor (DigitalOcean, AWS, etc)

```bash
# 1. Copie o projeto para o servidor
scp -r wine_recommender user@server:/home/user/

# 2. SSH no servidor
ssh user@server

# 3. Instale Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# 4. Configure variáveis de ambiente
cd /home/user/wine_recommender
cat > .env.production << EOF
RAILS_ENV=production
RAILS_MASTER_KEY=$(cat config/master.key)
MAILER_FROM=noreply@wine-recommender.com
MAILER_HOST=seu-dominio.com
SMTP_ADDRESS=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=seu_email@gmail.com
SMTP_PASSWORD=sua_senha_app
EOF

# 5. Build e inicie
docker-compose -f docker-compose.prod.yml up -d

# 6. Execute migrações
docker-compose -f docker-compose.prod.yml exec web rails db:migrate
```

### docker-compose.prod.yml

```yaml
version: '3.8'

services:
  postgres:
    image: postgres:15-alpine
    environment:
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
    volumes:
      - postgres_data:/var/lib/postgresql/data
    restart: always

  redis:
    image: redis:7-alpine
    restart: always

  web:
    build: .
    command: bash -c "bundle exec rails db:migrate && bundle exec puma -b 0.0.0.0 -p 3000"
    ports:
      - "3000:3000"
    depends_on:
      - postgres
      - redis
    environment:
      RAILS_ENV: production
      DATABASE_URL: postgresql://postgres:${POSTGRES_PASSWORD}@postgres:5432/wine_recommender
      REDIS_URL: redis://redis:6379/1
    restart: always

  sidekiq:
    build: .
    command: bundle exec sidekiq -c 5
    depends_on:
      - postgres
      - redis
    environment:
      RAILS_ENV: production
      DATABASE_URL: postgresql://postgres:${POSTGRES_PASSWORD}@postgres:5432/wine_recommender
      REDIS_URL: redis://redis:6379/1
    restart: always

  nginx:
    image: nginx:latest
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf:ro
      - ./ssl:/etc/nginx/ssl:ro
    depends_on:
      - web
    restart: always

volumes:
  postgres_data:
```

## 4. CI/CD com GitHub Actions

Crie `.github/workflows/ci.yml`:

```yaml
name: CI

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    
    services:
      postgres:
        image: postgres:15
        env:
          POSTGRES_PASSWORD: postgres
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
      
      redis:
        image: redis:7
        options: >-
          --health-cmd "redis-cli ping"
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
    
    steps:
      - uses: actions/checkout@v3
      
      - name: Set up Ruby
        uses: ruby/setup-ruby@v1
        with:
          ruby-version: 3.3.0
          bundler-cache: true
      
      - name: Setup test database
        run: bundle exec rails db:create db:migrate
        env:
          DATABASE_URL: postgresql://postgres:postgres@localhost:5432/wine_recommender_test
      
      - name: Run tests
        run: bundle exec rspec
        env:
          DATABASE_URL: postgresql://postgres:postgres@localhost:5432/wine_recommender_test
          REDIS_URL: redis://localhost:6379/1
```

## 5. Monitoramento e Logs

### Heroku

```bash
# Ver logs em tempo real
heroku logs --tail

# Ver logs de erro
heroku logs --tail --ps worker

# Ver status dos dynos
heroku ps
```

### Render.com

- Dashboard do Render mostra logs em tempo real
- Integração com Sentry para error tracking

### Docker

```bash
# Ver logs
docker-compose logs -f web
docker-compose logs -f sidekiq
docker-compose logs -f postgres

# Acessar console Rails
docker-compose exec web rails console
```

## 6. Segurança para Produção

### Checklist

- [ ] Defina `RAILS_ENV=production`
- [ ] Configure `RAILS_MASTER_KEY` secretamente
- [ ] Use HTTPS (SSL/TLS)
- [ ] Configure CORS se necessário
- [ ] Configure rate limiting
- [ ] Use senhas fortes para banco de dados
- [ ] Ative logs de auditoria
- [ ] Configure backups automáticos do banco
- [ ] Use WAF (Web Application Firewall)
- [ ] Configure alertas para erros

### Exemplo de Rate Limiting

Adicione ao `Gemfile`:
```ruby
gem 'rack-attack'
```

Configure em `config/initializers/rack_attack.rb`:
```ruby
Rack::Attack.throttle('req/ip', limit: 300, period: 5.minutes) do |req|
  req.ip
end
```

## 7. Backup e Disaster Recovery

### Heroku

```bash
# Crie backup do banco
heroku pg:backups:capture

# Liste backups
heroku pg:backups

# Restaure backup
heroku pg:backups:restore <backup-id> DATABASE_URL
```

### Render.com

- Backups automáticos diários
- Retenção de 30 dias
- Restauração via dashboard

### Docker

```bash
# Backup PostgreSQL
docker-compose exec postgres pg_dump -U postgres wine_recommender > backup.sql

# Restaure
docker-compose exec postgres psql -U postgres wine_recommender < backup.sql
```

## 8. Troubleshooting

### Aplicação lenta

```bash
# Heroku
heroku logs --tail | grep "Completed"

# Verifique tamanho do banco
heroku pg:info

# Escale se necessário
heroku ps:scale web=2
```

### Jobs não processados

```bash
# Verifique se Sidekiq está rodando
docker-compose ps sidekiq

# Verifique fila Redis
docker-compose exec redis redis-cli
LLEN "queue:default"

# Reinicie Sidekiq
docker-compose restart sidekiq
```

### Erro de memória

```bash
# Aumente RAM do dyno (Heroku)
heroku ps:type web=standard-1x

# Ou em Docker, ajuste limits:
docker-compose.yml:
  web:
    mem_limit: 2g
```

## 9. Escalabilidade

### Horizontal Scaling

```bash
# Heroku
heroku ps:scale web=3 worker=2

# Docker Swarm
docker swarm init
docker stack deploy -c docker-compose.yml wine_recommender
```

### Otimizações

1. **Caching**: Configure Redis para Action Cache
2. **CDN**: Use Cloudflare para assets
3. **Database Replication**: Replica de leitura para queries heavy
4. **Background Jobs**: Distribua jobs entre workers
5. **Asset Precompilation**: Pré-compila assets em build time

---

Para dúvidas, consulte a documentação oficial:
- [Heroku Docs](https://devcenter.heroku.com/)
- [Render Docs](https://render.com/docs)
- [Docker Docs](https://docs.docker.com/)
