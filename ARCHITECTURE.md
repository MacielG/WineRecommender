# Arquitetura - Wine Recommender

## 📐 Visão Geral da Arquitetura

```
┌─────────────────────────────────────────────────────────────┐
│                      CAMADA DE APRESENTAÇÃO                  │
│  (Views: ERB Templates, Bootstrap, Google Charts)            │
└─────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────┐
│                      CAMADA DE CONTROLADORES                 │
│  (Rails Controllers, Pundit Policies)                        │
└─────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────┐
│                      CAMADA DE NEGÓCIO                       │
│  (Models, Validators, Recommendation Engine)                 │
└─────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────┐
│                      CAMADA DE DADOS                         │
│  (PostgreSQL, Active Record)                                 │
└─────────────────────────────────────────────────────────────┘

                    SISTEMA ASSÍNCRONO
┌─────────────────────────────────────────────────────────────┐
│  Sidekiq Job Queue → Redis → Background Workers              │
└─────────────────────────────────────────────────────────────┘
```

## 🗄️ Diagrama ER (Entidade-Relacionamento)

```
┌─────────────┐
│    User     │
├─────────────┤
│ id (PK)     │
│ email       │
│ name        │
│ preferences │
│ location    │
└─────────────┘
      │ 1
      │
      ├─────────┐─────────┐──────────┐
      │         │         │          │
      │ N       │ N       │ N        │ N
  ┌───────┐  ┌──────────────┐  ┌─────────┐  ┌──────────┐
  │ Wine  │  │Recommendation│  │ Report  │  │WineRoute │
  ├───────┤  ├──────────────┤  ├─────────┤  ├──────────┤
  │ id    │  │ id           │  │ id      │  │ id       │
  │ name  │  │ user_id (FK) │  │user_id  │  │user_id   │
  │ price │  │ wine_id (FK) │  │type     │  │ name     │
  │ rating│  │ score        │  │status   │  │waypoints │
  │ grape │  │ reason       │  │content  │  │distance  │
  └───────┘  └──────────────┘  └─────────┘  └──────────┘
      │               ↑
      │ N             │ N
      │         ┌─────────┐
      │         │ Winery  │
      │         ├─────────┤
      │         │ id      │
      │         │ name    │
      │         │ region  │
      │         │ coords  │
      │         └─────────┘
      └─────────────────────
```

## 🔄 Fluxo de Dados - Geração de Recomendações

```
┌──────────────────┐
│  User Interface  │
│ (Botão: Generate)│
└────────┬─────────┘
         │
         ↓
┌──────────────────────────┐
│ RecommendationsController│
│ POST /recommendations    │
└────────┬─────────────────┘
         │
         ↓
┌──────────────────────────────────┐
│ GenerateRecommendationsJob       │
│ (Sidekiq - Background Process)   │
└────────┬─────────────────────────┘
         │
         ↓
┌──────────────────────────────────┐
│ Recommendation.generate_for_user │
│ - Recupera preferências do user  │
│ - Cria vetor de preferência      │
│ - Para cada vinho no sistema:    │
│   • Cria vetor do vinho          │
│   • Calcula similaridade cosine  │
│   • Armazena score               │
│ - Ordena por score DESC          │
│ - Cria Records (top 10)          │
└────────┬─────────────────────────┘
         │
         ↓
┌──────────────────────────┐
│  Redis Job Queue         │
│  (Sidekiq Complete)      │
└────────┬─────────────────┘
         │
         ↓
┌──────────────────────────┐
│ RecommendationMailer     │
│ (Envia email com top 10) │
└──────────────────────────┘
```

## 🧮 Algoritmo de Recomendação

### Entrada
```
User Preferences:
- grape_types: ["Cabernet Sauvignon", "Merlot"]
- regions: ["Bordeaux", "Napa"]
- max_price: $150
- min_rating: 4.0
```

### Processamento

1. **Vetorização de Preferências**
```ruby
user_vector = [
  max_price / 500,        # $150 → 0.30
  min_rating / 5,         # 4.0 → 0.80
  0.5, 0.5, 0.5           # Default para composição química
]
```

2. **Vetorização do Vinho**
```ruby
wine_vector = [
  price / 500,            # $80 → 0.16
  rating / 5,             # 4.5 → 0.90
  alcohol / 15,           # 13% → 0.87
  acidity / 10,           # 5.5 → 0.55
  tannins / 1000          # 450 → 0.45
]
```

3. **Similaridade Cosine**
```
cos(θ) = (u · v) / (||u|| × ||v||)

Exemplo:
u · v = (0.30 × 0.16) + (0.80 × 0.90) + ... = 1.145
||u|| = √(0.30² + 0.80² + 0.5² + 0.5² + 0.5²) = 1.206
||v|| = √(0.16² + 0.90² + 0.87² + 0.55² + 0.45²) = 1.391

similaridade = 1.145 / (1.206 × 1.391) ≈ 0.683
score = 0.683 × 100 ≈ 68.3%
```

4. **Bonus Pontos**
- Tipo de uva compatível: +5%
- Região compatível: +5%
- Rating > 4.5: +3%
- Preço dentro da faixa: +2%

### Saída
```
Top 10 Recomendações (ordenadas por score):
1. Château Margaux        82.3%
2. Opus One              75.1%
3. Penfolds Grange       71.8%
... etc
```

## 💾 Banco de Dados

### Tabelas Principais

#### Users
```sql
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  email VARCHAR UNIQUE NOT NULL,
  encrypted_password VARCHAR,
  name VARCHAR,
  preferences JSONB,
  location VARCHAR,
  latitude NUMERIC,
  longitude NUMERIC,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);

CREATE INDEX idx_users_email ON users(email);
```

#### Wines
```sql
CREATE TABLE wines (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL,
  grape_type VARCHAR,
  region VARCHAR,
  country VARCHAR,
  price DECIMAL(8,2),
  rating FLOAT DEFAULT 0,
  description TEXT,
  chemical_composition JSONB,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);

CREATE INDEX idx_wines_region ON wines(region);
CREATE INDEX idx_wines_grape_type ON wines(grape_type);
CREATE INDEX idx_wines_rating ON wines(rating DESC);
```

#### Recommendations
```sql
CREATE TABLE recommendations (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id),
  wine_id INTEGER REFERENCES wines(id),
  score FLOAT,
  rank INTEGER,
  reason VARCHAR,
  generated_at TIMESTAMP,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);

CREATE INDEX idx_recommendations_user_score 
  ON recommendations(user_id, score DESC);
```

## 🔐 Camada de Segurança

```
┌─────────────────────────────────────┐
│     HTTPS/SSL (Transport)           │
└─────────────────────────────────────┘
              ↓
┌─────────────────────────────────────┐
│  Devise (Authentication)             │
│  - Password hashing (bcrypt)         │
│  - Session management                │
│  - Remember me tokens                │
└─────────────────────────────────────┘
              ↓
┌─────────────────────────────────────┐
│  Pundit (Authorization)              │
│  - Role-based access                 │
│  - Policy enforcement                │
│  - Scope filtering                   │
└─────────────────────────────────────┘
              ↓
┌─────────────────────────────────────┐
│  CSRF Protection                     │
│  - Token validation                  │
│  - Header checking                   │
└─────────────────────────────────────┘
              ↓
┌─────────────────────────────────────┐
│  Input Validation                    │
│  - Strong parameters                 │
│  - Model validations                 │
│  - Type checking                     │
└─────────────────────────────────────┘
```

## ⚡ Performance e Otimizações

### Caching Strategy

```ruby
# Controller-level caching
caches_action :index, expires_in: 1.hour

# Fragment caching
<%= cache "wine_card_#{wine.id}" do %>
  <%= render 'wine_card', wine: wine %>
<% end %>

# Model-level caching
class Wine < ApplicationRecord
  scope :top_rated, -> { 
    where("rating >= 4.5").order(rating: :desc) 
  }
  
  cache_key_with_version
end
```

### Database Optimization

1. **Índices**
   - user_id, wine_id em Recommendations
   - region, grape_type em Wines
   - created_at em Recommendations

2. **N+1 Query Prevention**
```ruby
# Incluir associações
@recommendations = current_user.recommendations
  .includes(:wine)
  .top_scored
```

3. **Pagination**
```ruby
@wines = Wine.all.page(params[:page]).per(20)
```

## 🔄 Processos Assíncronos

### Sidekiq Job Queue

```
Job Enqueuing
      ↓
┌──────────────────┐
│   Redis Queue    │
│ (Default Queue)  │
└────────┬─────────┘
         ↓
┌──────────────────────────────┐
│  Sidekiq Worker Pool (5)     │
│ (Background Processing)       │
└────────┬─────────────────────┘
         ↓
┌──────────────────────────────┐
│  Job Execution               │
│  (Generate Recommendations)  │
└────────┬─────────────────────┘
         ↓
┌──────────────────────────────┐
│  Action Mailer               │
│  (Send Email Notification)   │
└──────────────────────────────┘
```

## 📊 Fluxo de Exportação de Relatório

```
┌─────────────────────────┐
│ Usuário clica "Gerar"   │
└────────┬────────────────┘
         │
         ↓
┌─────────────────────────────────┐
│ ReportsController#create         │
│ - Valida permissões (Pundit)    │
│ - Cria Record Report            │
│ - Enfileira GenerateReportJob   │
└────────┬─────────────────────────┘
         │
         ↓
┌─────────────────────────────────┐
│ GenerateReportJob (Sidekiq)     │
│ - Recupera recommendations      │
│ - Renderiza template PDF/CSV    │
│ - Salva arquivo                 │
│ - Atualiza status: completed    │
└────────┬─────────────────────────┘
         │
         ↓
┌─────────────────────────────────┐
│ ReportMailer#report_ready       │
│ - Envia email com link          │
│ - Notifica usuário              │
└─────────────────────────────────┘
```

## 🗺️ Otimização de Rotas (Route Optimization)

```
User Location: (37.7749, -122.4194)

Step 1: Find Nearby Wineries
┌────────────────────────────────┐
│ Winery A: (37.7800, -122.4100) │
│ Winery B: (37.7850, -122.4150) │
│ Winery C: (37.7700, -122.4250) │
└────────────────────────────────┘

Step 2: Nearest Neighbor Algorithm
Start → A (2.1 km) → B (1.8 km) → C (2.3 km) → Start

Step 3: Calculate Statistics
Total Distance: 8.2 km
Estimated Duration: 0.205 hours ≈ 12 minutes

Step 4: Store Route
┌────────────────────────────────┐
│ WineRoute Record               │
│ - user_id                      │
│ - total_distance: 8.2          │
│ - total_duration: 0.205        │
│ - waypoints: [coordinates]     │
└────────────────────────────────┘
```

## 📈 Escalabilidade

### Vertical Scaling (Aumentar recursos)
- Mais CPU para processamento
- Mais RAM para cache
- Melhor I/O de disco

### Horizontal Scaling (Distribuir carga)

```
Load Balancer (Nginx)
        ↓
    ┌───┴───┐
    ↓       ↓
  Web1    Web2  (Rails Servers)
    ↓       ↓
PostgreSQL (Primary)
    ↓
PostgreSQL (Replica) - Read-only

Sidekiq Workers (separados)
    ↓
Redis (Shared)
```

## 🛠️ Tecnologias

| Camada | Tecnologia | Propósito |
|--------|-----------|----------|
| **Web Server** | Puma | Servidor Ruby |
| **Framework** | Rails 7.1 | MVC Framework |
| **Banco Dados** | PostgreSQL | Armazenamento principal |
| **Cache** | Redis | Cache + Sidekiq |
| **Jobs** | Sidekiq | Processamento assíncrono |
| **Auth** | Devise | Autenticação |
| **Auth** | Pundit | Autorização |
| **API Client** | HTTParty | Integração com APIs |
| **PDFs** | Prawn | Geração de documentos |
| **Gráficos** | Google Charts | Visualização de dados |
| **CSS Framework** | Bootstrap | Styling |
| **Testing** | RSpec | Testes |
| **Deploy** | Docker | Containerização |

## 📝 Resumo de Componentes

```
wine_recommender/
├── app/models/                 # Domain logic
│   ├── user.rb                # Authentication + Preferences
│   ├── wine.rb                # Wine data + Search
│   ├── recommendation.rb       # ML algorithm
│   ├── report.rb              # PDF/CSV export
│   ├── winery.rb              # Location data
│   └── wine_route.rb          # Route optimization
│
├── app/controllers/           # HTTP request handling
│   ├── application_controller.rb
│   ├── dashboards_controller.rb
│   ├── wines_controller.rb
│   ├── recommendations_controller.rb
│   ├── reports_controller.rb
│   ├── user_preferences_controller.rb
│   ├── wineries_controller.rb
│   └── wine_routes_controller.rb
│
├── app/jobs/                  # Background jobs
│   ├── generate_recommendations_job.rb
│   └── generate_report_job.rb
│
├── app/policies/              # Authorization
│   ├── application_policy.rb
│   ├── wine_policy.rb
│   ├── recommendation_policy.rb
│   └── report_policy.rb
│
├── app/views/                 # Templates
│   ├── dashboards/
│   ├── wines/
│   ├── recommendations/
│   ├── reports/
│   └── shared/
│
└── config/                    # Configuration
    ├── routes.rb
    ├── database.yml
    ├── initializers/
    │   ├── devise.rb
    │   ├── sidekiq.rb
    │   └── action_mailer.rb
    └── puma.rb
```

---

Esta arquitetura segue as melhores práticas de Rails, incluindo separação de responsabilidades, escalabilidade e segurança.
