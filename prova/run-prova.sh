#!/usr/bin/env bash
# Prova do WineRecommender — executada no GitHub Actions (branch prova-wine).
#
# O que ela faz, sem alterar nenhum arquivo do app:
#   1. Tenta o build da stack do app como commitada (docker compose build).
#   2. Sobe a harness (infra do compose do app + serviço "prova", cuja imagem
#      inclui o grupo test — ver Dockerfile.prova).
#   3. Dentro do serviço prova: db:prepare, boot do servidor + GET /health,
#      e a suíte RSpec de spec/.
# Escreve o resumo em prova/resultado.md (o workflow grava de volta na branch)
# e os logs completos em prova/logs/ (o workflow sobe como artefato).
# Run #3 (21/12/2026): o app ganhou os arquivos de boot padrão
# (config/environment.rb, bin/rails, bin/rake, bin/setup; commit 4788a63c na
# master, espelhado nesta branch). Este toque no script é só o gatilho do
# workflow (paths) — nenhuma mudança de comportamento da harness.
# Run #4 (21/12/2026): o Gemfile ganhou de volta o bootsnap
# (gem "bootsnap", require: false; commit d46effa9 na master, espelhado
# nesta branch) e o Gemfile.lock foi regenerado. Mesmo papel deste toque:
# só o gatilho do workflow — nenhuma mudança de comportamento da harness.
# Run #5 (21/12/2026): o app ganhou o Rakefile padrão do Rails 7.1 e a
# declaração do narray foi corrigida para gem "numo-narray", "~> 0.9"
# (commit 68d6a57f na master, espelhado nesta branch), com o Gemfile.lock
# regenerado. Mesmo papel deste toque: só o gatilho do workflow.
# Run #6 (21/12/2026): o app ganhou o config.ru padrão do Rails 7.1
# (commit c7f47714 na master, espelhado nesta branch). E a harness mudou de
# comportamento DE VERDADE desta vez: cada passo que falha grava no
# resultado.md também o trecho decisivo do log (o anúncio da exceção —
# classe, mensagem e primeiras linhas do trace), via trecho_excecao() —
# correção do limite medido na Run #5, em que a linha do erro de
# inicialização ficou fora das caudas gravadas.
# Run #9 (21/12/2026): redisparo da MESMA árvore da Run #8 (+ a deleção do
# entrypoint legado, que já estava na branch). A Run #8 executou a prova
# (5m16s), mas o commit de resultado não pousou: a deleção do entrypoint
# (f5e70a31) moveu a branch entre o checkout e o push do passo final do
# workflow — push rejeitado (non-fast-forward) e o job fechou em Failure.
# Defesa registrada: nada se empurra pra prova-wine entre o disparo e o
# pouso do resultado. Este toque é só o gatilho.
# Run #8 (21/12/2026): o app recebeu o LOTE INTEIRO da auditoria do scaffold
# (18 RESTAURAR + 1 REMOVER; commit do lote na master, espelhado nesta branch).
# E a harness ganhou o passo 3a-bis: com o db:prepare verde, o db/schema.rb
# gerado dentro do contêiner é copiado pro checkout e commitado nesta branch
# pelo próprio script (item 16 do lote — o schema nasce do prepare verde, não
# se escreve à mão); sem prepare verde, o item fica registrado como pendente
# no resultado, com o motivo.
# Run #10 (21/12/2026): removida a linha 22 de config/initializers/devise.rb
# (config.expire_auth_token_on_change — a opção não existe no Devise 4.9.4;
# defeito nº 9 medido na Run #9; commit aa4bf040 na master, espelhado nesta
# branch). Este toque é só o gatilho do workflow — nenhuma mudança de
# comportamento da harness.
# Run #11 (21/12/2026): auditoria do devise.rb INTEIRO contra a fonte primária
# do Devise 4.9.4 (template do gerador + mattr_accessor de lib/devise.rb +
# Devise::Models.config dos módulos), por ordem dele de estudar a documentação
# e aplicar a escolha mais robusta em vez de corrigir linha a linha: a linha
# lockout_strategy virou lock_strategy (setter real, valor :failed_attempts
# válido) e a linha config.failed_attempts foi REMOVIDA (não é opção do
# Devise — é atributo/coluna do model Lockable; o limiar é maximum_attempts,
# que o arquivo já define). Todas as demais linhas conferem com um setter real
# da 4.9.4 e ficaram intocadas. Commit 12f9f321 na master, espelhado nesta
# branch. Este toque é só o gatilho do workflow.
# Run #12 (21/12/2026): auditoria dos TRÊS arquivos de ambiente
# (config/environments/test.rb, development.rb, production.rb) contra a fonte
# primária do Rails (templates da tag v7.1.3 + existência de cada setter nas
# classes de configuração da 7.1.6, a versão do lock), na mesma régua robusta
# da auditoria do devise.rb: development.rb e production.rb conferem por
# inteiro (toda atribuição é setter real ou chave consumida pelo framework —
# nada removido); no test.rb, a linha
# config.active_record.query_cache_enabled = false foi REMOVIDA com o seu
# comentário (defeito nº 11, medido na Run #11: a chave não é setter do módulo
# ActiveRecord nem da Base, não está na lista de exceções do Railtie e a
# aplicação no on_load é sem guarda — NoMethodError; na 7.1 o query cache é
# estado por conexão, sem config de ambiente). Commit na master, espelhado
# nesta branch. Este toque é só o gatilho do workflow.
# Run #13 (21/12/2026): diagnóstico do defeito nº 12 na fonte primária do
# Devise 4.9.4 — o método devise chega aos models pelo hook
# ActiveSupport.on_load(:active_record) { extend Devise::Models } de
# lib/devise/orm/active_record.rb, e quem carrega esse arquivo é o
# initializer do app (template do gerador, seção ORM configuration): o
# config/initializers/devise.rb deste app é um placeholder escrito à mão e
# NÃO tinha a linha require 'devise/orm/active_record' — o hook nunca era
# registrado e o corpo de User chamava devise sem o método existir. A
# correção restaura a seção ORM canônica do template 4.9.4 no initializer
# (commit na master, espelhado nesta branch). Este toque é só o gatilho do
# workflow.
# Run #14 (21/12/2026): correções nomeadas dos defeitos nº 13 e nº 14,
# medidos na Run #13 — sai o t.index :user_id redundante da migration
# 20240101000006 (o t.references :user já cria o índice; o t.index
# :created_at fica) e o share_buttons do application_helper passa a somar
# os dois link_to como expressões (a string de classe do primeiro fecha
# antes do +, que concatena os links, não a string). Commit na master,
# espelhado nesta branch. Este toque é só o gatilho do workflow.
# Run #15 (21/12/2026): correção nomeada do defeito nº 15, medido na
# Run #14 — os specs de policy (spec/policies/*_spec.rb) morriam no load
# com undefined method 'permissions': o DSL permissions dos specs do
# Pundit não estava carregado. O spec/rails_helper.rb — o helper que os
# dois specs carregam (require 'rails_helper' no topo) — ganha a linha
# require "pundit/rspec" logo após o require 'rspec/rails' (commit
# 9f52e59b na master, espelhado nesta branch). Este toque é só o gatilho
# do workflow.
# Run #16 (21/12/2026): RUN DE MAPEAMENTO — decisão dele de mapear as 83
# falhas da Run #15 por causa ANTES de corrigir qualquer grupo. NENHUMA
# correção de app, spec ou Gemfile nesta rodada: a única mudança é esta
# harness, que ganha o passo 3c-bis — o RSpec roda uma segunda vez com
# --format json --out e o inventário completo (um objeto por exemplo, com
# status, full_description e exception{class,message,backtrace}) é
# gravado em prova/rspec-falhas.json dentro do contêiner, copiado pro
# checkout e commitado nesta branch pelo próprio script (mesmo mecanismo
# do schema.rb do passo 3a-bis; o caminho não está nos paths do workflow
# e o commit vai com [skip ci], sem redisparo). Motivo: o artefato
# prova-logs do Actions não é baixável pelo conector — nas Runs #5 e #15
# só parte das falhas pôde ser nomeada a partir das caudas do
# resultado.md. Com o JSON versionado, o mapa causa → exemplos →
# arquivos sai do inventário inteiro, não da amostra da cauda.
# Run #17 (21/12/2026): LOTE 1 do mapa da Run #16 (autorização dele) —
# causas A + E + C, que cobrem 75 dos 83 exemplos vermelhos. (A) Causa A
# (58, defeito de app): app/models/user.rb perde a declaração
# store :preferences (serialização feita pra coluna string) sobre a
# coluna jsonb users.preferences — todo User.new morria no
# init_preferences com TypeError (Hash em coluna serializada como
# String); o preferences vira jsonb nativo (lê/escreve o Hash direto) e
# os cinco acessores que o store fornecia viram métodos sobre o Hash da
# coluna, com chaves string. (E) Causa E (14, dependência faltante): os
# matchers do shoulda-matchers (validate_presence_of, belong_to, …) não
# existiam no bundle — a gem entra no grupo :test do Gemfile e o
# spec/rails_helper.rb ganha o bloco canônico Shoulda::Matchers.configure
# (integrate rspec + rails). (C) Causa C (3, dependência faltante): a
# gem rails-controller-testing entra no grupo :test (o assigns dos specs
# de controller foi extraído do core pro gem na era Rails 5+; a própria
# mensagem de erro a nomeia). Gemfile.lock regenerado (170 specs; só as
# duas gems novas entram). Commit 47c1b07d na master, espelhado nesta
# branch. Este toque é só o gatilho do workflow.
# Run #18 (21/12/2026): LOTE 2 do mapa, metade F+G (autorização dele) —
# os dois specs de job (spec/jobs/generate_recommendations_job_spec.rb e
# spec/jobs/generate_report_job_spec.rb) foram reescritos na stack
# Sidekiq, que é a do app (os jobs fazem include Sidekiq::Job, sem
# ActiveJob): saem o matcher have_enqueued_job e o perform_now; entram
# require 'sidekiq/testing' + Sidekiq::Testing.fake!, a contagem de
# JobClass.jobs com os args conferidos nos exemplos de fila, e a execução
# direta JobClass.new.perform(...) nos exemplos de comportamento —
# asserções e intenções idênticas, 14/14 exemplos em 1:1 com o inventário
# da Run #17. Commit 081faac8 na master, espelhado nesta branch. A metade
# D do lote 2 (specs de escrita de wines) NÃO entrou: a condição de
# parada disparou — o namespace admin declarado nas rotas não tem
# controller nenhum no código — e o D se juntou à decisão ampliada da
# superfície de escrita (Lote 3). Este toque é só o gatilho do workflow.
# Run #19 (21/12/2026): a Run #18 foi INVALIDADA por defeito de build
# DESTA harness (não do app): o Dockerfile.prova copiava só o Gemfile
# antes do bundle install — sem o lock no contexto, o install resolvia
# as versões FRESCAS do dia e o COPY . . seguinte sobrescrevia o
# Gemfile.lock da imagem pelo lock versionado; no runtime, o bundle exec
# materializava contra o lock e não achava as versões fixadas dele
# (Bundler::GemNotFound: debug-1.13.2, aws-partitions-1.1324.0,
# rexml-3.5.0 — os três passos morreram nisso, sem tocar no app).
# Correção de harness, uma linha: o Dockerfile.prova passa a copiar
# Gemfile E Gemfile.lock antes do install (build determinístico,
# fixado no lock versionado — a mesma forma do Dockerfile do app).
# Esta Run #19 re-mede o lote 2 F+G que a #18 não mediu.
# Run #20 (21/12/2026): LOTE 3 AMPLIADO (decisão dele) — o app vira o
# que os specs pressupõem, não o contrário. (1) Superfície pública de
# escrita real: config/routes.rb perde o only: [:index, :show] de wines
# e vira resources :wines completo — as ações new/create/edit/update/
# destroy que o WinesController público já implementa ficam alcançáveis.
# (2) A declaração morta do namespace admin (resources :wines sem
# controller nenhum no código — a listagem de app/controllers não tem
# diretório admin/) é APAGADA das rotas; o bloco só declarava wines
# (condição de parada conferida antes). (3) N1 resolvido: a WinePolicy
# chama user.admin? em update?/destroy? e o User não tinha o método nem
# a coluna (schema conferido: users sem admin/role) — a migration
# 20240101000007 adiciona a coluna admin (boolean, default false, null
# false) e o admin? nasce do atributo. Nenhum spec foi alterado: os 7
# exemplos D (GET #new ×3, POST #create ×4) e os 2 do N1 executam contra
# o app real. Commit 93d49f8a na master, espelhado nesta branch. Com o
# prepare verde, o schema.rb regenerado (versão 2024_01_01_000007) é
# capturado pela harness no passo do schema. Este toque é só o gatilho
# do workflow.
# Run #21 (21/12/2026): LOTE 4 do mapa (decisão dele) — A′ + família N3.
# (1) A′: app/models/wine.rb perde o store :chemical_composition sobre a
# coluna jsonb (o gêmeo da causa A, revelado pela Run #20 nos POST #create:
# TypeError Hash→String no @wine.save) e ganha os quatro acessores como
# métodos sobre o Hash nativo, no padrão provado do lote 1 no User —
# pré-voo por clone conferido por hash: o consumo é pelo Hash (to_vector,
# factory, seeds, strong params) + os getters na view wines/show, todos
# preservados dentro do próprio wine.rb. (2) Família N3: o
# Report#export_as_pdf chamava table.rows sem argumento, mas no
# prawn-table 0.2.2 rows(row_spec) exige 1 (fonte da gem conferida) —
# ArgumentError medido na Run #20 (report.rb:76); a iteração vira
# table.cells.each { |cell| cell.size = 9 }, mesma intenção (fonte 9 em
# toda célula), sem tocar na assinatura nem no retorno (o
# Prawn::Document que o spec espera e o job renderiza) — reprodução
# local com prawn 2.5.0 + prawn-table 0.2.2: o código original levanta
# o mesmo ArgumentError e o corrigido devolve um Document cujo render
# começa com %PDF. Commit 98a554b4 na master, espelhado nesta branch.
# Este toque é só o gatilho do workflow.
# Run #22 (21/12/2026): ETAPA 2 da sequência aprovada da Protocolo —
# run de MEDIÇÃO, sem nenhuma correção de app ou spec. A harness ganha o
# passo 3a-ter, executado depois do db:prepare e antes do boot/suíte:
# (H) imprime a contagem de wines do banco de teste recém-preparado
# (a ENTRADA, total e nos quatro escopos contados) e roda os 4 exemplos
# do H isolados com a seed 20261221 registrada; (F+G) executa o
# prova/diagnostico-etapa2.rb dentro do serviço prova — o script monta o
# cenário dos specs (user + report pdf + 5 recommendations, em transação
# revertida), roda o GenerateReportJob de verdade e depois repete o
# caminho PDF FORA do rescue do job, fase a fase (export_as_pdf, render,
# File.write, update e mailer), imprimindo classe, mensagem e backtrace
# da exceção que o perform resgata e engole. Os dois diagnósticos vão
# pro prova/resultado.md, commitado pelo passo final do workflow.
# Run #23 (21/12/2026): ETAPAS 3+6 da sequência aprovada da Protocolo —
# CORREÇÕES POR MECANISMO + FECHAMENTO, sob aprovação CONDICIONADA dele
# ("so se tiver plano e conteção de erros"): o plano desta corrida, com a
# previsão nominal por correção e a regra de contenção, foi escrito no
# registro ANTES dos pushes. O app/spec muda no commit 55789949 da
# master, espelhado nesta branch: (resíduo F+G) a escrita do PDF no
# GenerateReportJob vira File.binwrite — o File.write em modo texto
# levantava Encoding::UndefinedConversionError sobre a string binária
# (ASCII-8BIT) do render do Prawn, exceção que o rescue engolia (medido
# na Run #22); a linha do CSV fica intacta. (N2) o matcher de inclusão de
# report_spec ganha .with_message(/is not a valid report type/) — a
# mensagem-regra que o model declara. (N4) o setup do exemplo de
# ordenação cria as recommendations com scores individuais (50/75/25) —
# o exemplo morria no setup (Array na coluna float) e nunca chamava
# recommendations_data. (N5) o matcher de unicidade de user_spec ganha
# .case_insensitive — a regra efetiva do app (Devise
# case_insensitive_keys). E a HARNESS muda de comportamento DE VERDADE:
# o passo 3a-ter vira a defesa permanente do H (contagem pós-prepare,
# momento 1 = os 50 seeds que o db:prepare carrega — mecanismo do H
# CONFIRMADO na Run #22), o novo passo 3a-quater recria o banco de teste
# SÓ DO SCHEMA (a correção do H por mecanismo: a suíte roda sobre o
# banco limpo; o prepare segue como prova, com a impressão digital do
# mecanismo) e imprime a contagem de entrada da suíte (momento 2,
# esperado 0), os 4 isolados do H rodam contra o banco limpo, e o novo
# passo 3d é o SMOKE da Etapa 6 (um request por fluxo principal, com
# sessão Devise de verdade). O diagnóstico da Etapa 2
# (prova/diagnostico-etapa2.rb) se aposenta — cumpriu o papel; o arquivo
# fica na branch como registro. Previsão nominal registrada: H 4→0,
# resíduo F+G 2→0, N2 1→0, N4 1→0, N5 1→0 — total 9→0 (91/91).
# CONTENÇÃO (regra dura dele): qualquer desvio da previsão para a
# corrida e devolve o inventário por exemplo, sem lote improvisado.
# Run #24 (22/12/2026): FASE 1 da execução do plano da leitura de
# arquitetura (APROVADO por ele em 22/12/2026 ~09:07) — SÓ MEDIÇÃO,
# nenhum arquivo de app ou de spec muda nesta run. A harness ganha:
# (i) o passo 3a-quinquies, diagnóstico D1 (prova/diagnostico-d1.rb,
# transação revertida): a conferência instrumentada do estado do
# GenerateReportJob ANTES da correção do factory — previsão registrada
# no plano: status pós-perform 'completed' + subject "Your Wine Report
# is Ready for Download!" + 1 delivery; (ii) o passo 3c-ter, protocolo
# de reexecuções contadas do D3 (3 execuções de
# spec/mailers/recommendation_mailer_spec.rb:22, placar gravado sem
# veredito — linha de base da intermitência); (iii) o D4: o servidor do
# 3b sobe com pidfile explícito e passa a ser encerrado PELO PIDFILE
# (sai o pkill -f "rails server", que não casava o título do processo
# Puma), e o smoke do 3d é ISOLADO — servidor próprio com pidfile
# próprio (tmp/pids/smoke.pid) e porta própria (3001), encerrado pelo
# pidfile — com a captura da primeira exceção anunciada no log do Puma
# do smoke (a nomeação dos 500s do D4) e três sondas novas:
# SMOKE_WINE_ROUTES e SMOKE_RECOMMENDATIONS (GET com sessão, pros
# colaterais 7 e 8) e SMOKE_TURBO_SIGN_OUT (presença de
# data-turbo-method="delete" no corpo da raiz com sessão, pro
# colateral 6). Previsões nominais desta run no registro (plano das
# Runs #24/#25 em demos-ampliacao-progresso.md). As CORREÇÕES (D1–D4 +
# colaterais) só entram na Run #25, no que esta medição confirmar.
# Run #25 (22/12/2026): FASE 2 do plano da leitura de arquitetura —
# as CORREÇÕES aprovadas, no que a Fase 1 (Run #24) confirmou. Espelho
# do commit 724da56a da master: (D1) factory de report nasce 'pending'
# — a conferência instrumentada da Run #24 mediu o job completando o
# ciclo (status 'completed' + subject "Your Wine Report is Ready for
# Download!" + 1 delivery), enterrando a teoria da exceção resgatada;
# (D2) user_spec ganha subject via factory pro matcher de unicidade
# .case_insensitive (zero app); (D3) mailer_spec com nome fixo com
# apóstrofo ("Ana O'Brien") e expectativa contra a forma escapada —
# o passo 3c-ter repete as 3 reexecuções contadas, agora acompanhando
# o veredito; (D4(a)) navbar com edit_user_preference_path (singular);
# (colateral 6) Sign Out na forma Turbo (data: { turbo_method:
# :delete }); (colateral 7) WineRoute ganha scope :recent na forma do
# Report; (colateral 8) RecommendationsController guarda o average
# nil com &. — os NoMethodError dos colaterais 7/8 foram CONFIRMADOS
# por medição no log do smoke da Run #24. FORA desta run, por decisão
# registrada ANTES do push: a correção do manifest.js — a exceção
# nomeada na Run #24 foi ActionView::Template::Error "link_directory
# argument must be a directory" (a linha link_directory ../javascripts
# do manifest aponta pra app/assets/javascripts/, diretório que deixou
# de existir na migração importmap do lote do scaffold) — NÃO está no
# plano aprovado e volta pra decisão dele; por isso os fluxos HTML do
# smoke seguem 500 nesta run (a exceção troca: somem os NoMethodError
# dos controllers; fica o Template::Error do layout) e o fechamento
# (amostra + rótulo) segue bloqueado por esse item. O LOCKABLE segue
# intocado — decisão de produto que volta a ele com o retorno.
# Previsões nominais no registro: suíte 91/91 nas duas execuções
# (D1/D2/D3 verdes, nenhum outro exemplo mudando) + reexecuções do
# mailer verdes + smoke isolado medindo as trocas de exceção.
# CONTENÇÃO: desvio → para e devolve o inventário por exemplo.
# Run #26 (22/12/2026): os DOIS itens que voltaram pra decisão dele
# na rodada #24/#25, APROVADOS como recomendados ("Pode seguir
# recomendação", 22/12 ~09:32). Espelho do commit 44056d9a da
# master: (ITEM 1 — manifest) sai a linha órfã
# //= link_directory ../javascripts .js de app/assets/config/
# manifest.js — a exceção nomeada na Run #24 (ActionView::
# Template::Error "link_directory argument must be a directory"):
# o diretório app/assets/javascripts/ morreu na migração importmap
# do lote do scaffold e a linha link_tree ../../javascript .js já
# cobre o entrypoint real; nenhum outro alvo do manifest muda.
# (ITEM 2 — lockable opção B) saem de config/initializers/devise.rb
# exatamente as 4 linhas do pacote aprovado (maximum_attempts,
# lock_strategy, unlock_strategy, unlock_in): a conta NÃO trava e
# o config passa a dizer a verdade — a config era órfã (o model
# nunca declarou :lockable e o schema não tem as colunas); model e
# schema intocados; unlock_keys e last_attempt_warning ficam (fora
# das 4 linhas do pacote). Previsões nominais no registro: suíte
# segue 91/91 nas duas execuções sem nenhum exemplo mudar (o item 2
# é config órfã) + fluxos HTML do smoke isolado em 200/302 próprios
# e SMOKE_TURBO_SIGN_OUT=presente (o item 1) → amostra → troca do
# rótulo. CONTENÇÃO DELE: se o sassc × Bootstrap (não medido)
# aparecer depois do manifest, é desvio nomeado — para, sem
# improviso, e o fechamento não executa. Este toque no script é só
# o gatilho do workflow (paths) — nenhuma mudança de comportamento
# da harness.
# Run #27 (22/12/2026): CORREÇÃO MÍNIMA do perform_later, APROVADA
# por ele (~10:30, pelo botão da lista: "2 pontos + 1 spec").
# Espelho do commit fb387e1b da master: (1) Report#generate_async —
# GenerateReportJob.perform_later → perform_async; (2)
# RecommendationsController#create — GenerateRecommendationsJob.
# perform_later → perform_async. O Sidekiq 7.3.9 NÃO implementa
# perform_later (fonte primária: lib/sidekiq/job.rb da v7.3.9) —
# criar relatório e regenerar recomendações pela tela levantavam
# NoMethodError em qualquer ambiente; a prova verde nunca cobriu
# esse caminho (os specs chamavam o perform direto; o smoke nunca
# criou relatório via UI). (3) spec novo de enfileiramento do
# generate_async em spec/models/report_spec.rb (sidekiq/testing
# fake: jobs +1 com args [report.id]) — a lacuna de cobertura vira
# regressão permanente. Previsão nominal no registro: suíte 92
# examples (91 + 1), 0 failures nas DUAS execuções, nenhum exemplo
# antigo mudando de estado, defesa do H intacta. CONTENÇÃO: desvio
# → para e devolve o inventário por exemplo; a página do portfólio
# só atualiza os números da prova se o verde confirmar. Este toque
# no script é só o gatilho do workflow (paths) — nenhuma mudança de
# comportamento da harness.
# Run #28 (23/12/2026): TETO do connection_pool < 3 — correção do
# deploy da DEMO no Render (missão dele ao chat principal:
# "corrija e me mostre pronto"). Espelho do commit 62c96929 da
# master: o Gemfile declara gem "connection_pool", "< 3" e o lock
# regenerado move connection_pool 3.0.3 → 2.5.5 (diff só nessa
# subárvore + a linha em DEPENDENCIES; nenhuma outra gem muda).
# Medido no Render (deploy dep-dclk0aifngtc73cpiha0, sobre a
# master fb387e1b): o boot morria em db:prepare com ArgumentError
# "wrong number of arguments (given 1, expected 0)" em
# connection_pool.rb:53, chamado pelo RedisCacheStore do
# activesupport 7.1.6 — a 3.x virou keyword-only e o store da 7.1
# chama com hash posicional. Previsão nominal: suíte segue 92/92
# nas duas execuções e db:prepare/boot passam (o defeito morava
# exatamente no boot com o cache Redis). Este toque no script é
# só o gatilho do workflow (paths) — nenhuma mudança de
# comportamento da harness.
# Run #29 (23/12/2026): CORREÇÃO do resend_settings + DEFESA DE
# PRODUÇÃO permanente. O redeploy da demo no Render sobre a master
# 62c96929 (a do connection_pool) morreu UM PASSO ADIANTE no boot:
# NoMethodError: undefined method 'resend_settings=' em
# config/initializers/resend_delivery.rb:10, via railtie.rb:62 do
# actionmailer 7.1.6 (deploy dep-dclk5tgae00c73a82u40). Causa
# MEDIDA — não é a gem "resend" faltando: o initializer registra a
# classe LOCAL ResendDelivery (lib/resend_delivery.rb) e a gem nem
# está no Gemfile/lock (grep = 0). O mecanismo: production.rb
# punha config.action_mailer.resend_settings = {...}; quem aplica
# as opções de config.action_mailer é o railtie do ActionMailer,
# dentro de on_load(:action_mailer) — que dispara quando o
# initializer referencia ActionMailer::Base, ANTES de o
# add_delivery_method da mesma linha executar (é ele quem define
# o acessor resend_settings=). Correção (master, 1 linha
# removida + comentário do mecanismo): SAI o resend_settings do
# production.rb — a ResendDelivery lê a chave direto de
# ENV["RESEND_API_KEY"] quando os settings não a trazem (o
# fallback já existia na classe); delivery_method = :resend
# fica. Gemfile/lock INTOCADOS nesta run.
# O BURACO que deixou o defeito passar: a prova rodava SÓ em
# RAILS_ENV=test (o production.rb nem é lido em test) E a branch
# prova-wine nem tinha os arquivos da preparação da demo
# (initializers/resend_delivery.rb, lib/resend_delivery.rb e os
# production.rb/database.yml/action_mailer.rb atuais da master)
# — a camada de produção nunca era exercitada. DEFESA desta run:
# (1) espelho dos 5 arquivos da camada de produção vindos da
# master (production.rb corrigido, initializers/
# resend_delivery.rb, lib/resend_delivery.rb, database.yml,
# initializers/action_mailer.rb); (2) passo 3e PERMANENTE neste
# script: smoke de produção (db:prepare com RAILS_ENV=production
# nas condições do Render — RESEND_API_KEY/DATABASE_URL/
# SECRET_KEY_BASE dummy gerados na hora, nenhum segredo real —
# + runner conferindo a fiação do mailer), e o VEREDITO deste
# script passa a exigir o smoke verde. Previsão nominal: suíte
# segue 92/92 nas duas execuções; prepare/boot/HTTP como na Run
# #28; smoke de produção verde (PROD_PREPARE exit 0,
# PROD_DELIVERY_METHOD=resend, PROD_DELIVERY_CLASS=
# ResendDelivery, PROD_DELIVERY_API_KEY_DO_ENV=true).
# Run #30 (23/12/2026): ajuste SÓ DA HARNESS no passo 3e (app
# intocado; a correção do resend_settings já está na master
# 2bb93877). Medido na Run #29 (51243124023): a suíte seguiu
# 92/92 nas duas execuções e o db:prepare de produção PASSOU
# pelo load do environment — nenhum NoMethodError do
# resend_settings; o defeito está morto — e morreu DEPOIS, na
# conexão com o banco: PG::ConnectionBad "password
# authentication failed" usando a DATABASE_URL que o passo
# montava, enquanto a configuração discreta (DB_HOST/
# DB_USERNAME/DB_PASSWORD, já no ambiente do serviço prova)
# autenticou normalmente na MESMA execução em todos os passos
# de test. O mecanismo da divergência da URL dentro da harness
# NÃO foi isolado (registrado como medido, sem teoria); o que a
# defesa precisa provar é o load do environment de produção,
# que não depende da fonte da string de conexão. Correção: o
# passo 3e deixa de montar DATABASE_URL e usa a configuração
# discreta DB_* do próprio serviço (o database de produção é o
# wine_recommender_production descartável da harness; o runner
# grava PROD_DB_DATABASE como conferência). Previsão nominal:
# tudo como na Run #29, com o smoke de produção verde por
# inteiro (prepare exit 0 + runner exit 0 + as três linhas
# PROD_ do mailer).
# Run #31 (23/12/2026): correção do pidfile da demo + passo 3f
# PERMANENTE (partida real). O deploy do Render sobre a master
# 2bb93877 (a do resend_settings) avançou até o fim do boot — o
# Rails subiu, a conta demo foi semeada, o relatório de
# demonstração concluiu e o Puma iniciou ouvindo na porta — e
# caiu ao GRAVAR O PID: "No such file or directory @ rb_sysopen
# - tmp/pids/demo-server.pid" (puma-6.6.1/lib/puma/
# launcher.rb:323, deploy dep-dclkfcbncjis73b3rtbg, 23/12
# 01:01). Mecanismo: o config/puma.demo.rb declara pidfile
# tmp/pids/demo-server.pid, a imagem não traz tmp/pids (o tmp/
# não é versionado) e o Puma chamado direto pelo config não
# cria o diretório — quem cria é o `rails server`. Correção
# (master, SÓ o bin/demo-start.sh): a partida passa a garantir
# o diretório que ela usa — `mkdir -p tmp/pids` logo após o cd,
# com o comentário do mecanismo. Demais caminhos tmp/ da
# partida, conferidos contra o MESMO deploy: o job escreve em
# tmp/ (a raiz, que existe — o relatório concluiu no deploy),
# o cache do bootsnap se cria sozinho (o boot atravessou
# db:prepare e o runner com ele antes de o Puma subir) e o
# puma.demo.rb não tem socket nem state_path (bind por porta)
# — nenhum outro mkdir cabe na correção.
# O BURACO que deixou o defeito passar: o passo 3e tinha o
# limite nomeado de NÃO subir o Puma pelo caminho real de
# partida — e o defeito morava exatamente aí. DEFESA desta
# run: (1) espelho dos 3 arquivos do caminho de partida vindos
# da master (bin/demo-start.sh CORRIGIDO, bin/demo_setup.rb,
# config/puma.demo.rb — a branch prova-wine não os tinha);
# (2) passo 3f PERMANENTE neste script: sobe o app pelo MESMO
# comando que o Render usa (bash bin/demo-start.sh, o
# dockerCommand do render.yaml), nas condições de produção do
# passo 3e (configuração discreta DB_*, SECRET_KEY_BASE/
# RESEND_API_KEY dummy gerados na hora, PORT própria 3002),
# depois de REMOVER tmp/pids do contêiner — sem o rm, o passo
# mediria o `mkdir -p tmp/pids` que o passo 3d faz pro smoke
# dele, não a partida real. Sonda HTTP no /health até 200 (ou
# o processo cair, com o trecho do log gravado), confere o
# pidfile GRAVADO (a asserção da regressão) e derruba o
# processo no fim (o Puma pelo pid do script — o exec faz o
# pid do script virar o Puma — e o Sidekiq irmão por varredura
# do /proc). O VEREDITO deste script passa a exigir o passo
# 3f verde. Limite nomeado do passo: roda na imagem da harness
# (Dockerfile.prova), não na imagem do app do Render — o build
# da imagem do app é o passo 1 e o deploy em si é do Render; o
# que o 3f cobre é a classe do defeito: o script de partida
# executado de ponta a ponta com tmp/pids ausente.
# Previsão nominal: suíte segue 92/92 nas duas execuções;
# prepare/boot/HTTP e smoke de produção como na Run #30;
# passo 3f verde (DEMO_START_HEALTH=200 +
# DEMO_START_PIDFILE=presente + DEMO_START_ENCERRADO=sim).
# Run #32 (23/12/2026): ajuste SÓ DA HARNESS no passo 3f (app
# intocado; a correção do pidfile já está na master 4590368f).
# Medido na Run #31 (51248081938): suíte 92/92 nas duas
# execuções, smoke de produção verde e, no 3f,
# DEMO_START_PIDFILE=presente — A CORREÇÃO DO APP ESTÁ PROVADA
# (o pidfile foi gravado com tmp/pids removido antes). O passo
# fechou DEMO_START_OK=nao por DOIS defeitos do próprio passo,
# ambos medidos: (1) DEMO_START_HEALTH=308 nas 120 tentativas —
# o production.rb:51 tem config.force_ssl = true e a sonda
# batia em http puro no contêiner; no Render isto não morde
# porque a borda termina o TLS e entrega a requisição com
# X-Forwarded-Proto: https, que é como o app a enxerga. O app
# estava DE PÉ e servindo (308 é o redirect do próprio Rails;
# DEMO_START_PROCESSO_VIVO=sim). Correção da sonda: o curl do
# 3f passa a enviar X-Forwarded-Proto: https — a mesma
# requisição que a borda do Render entrega ao contêiner.
# (2) exit 143 do passo e as linhas DEMO_START_ENCERRADO/log
# ausentes: a varredura do /proc por "sidekiq" casava o
# cmdline do próprio shell do exec (o texto inteiro do bash -c
# contém a palavra) e o passo se matava com SIGTERM.
# Correção: a partida sobe com setsid (grupo de processos
# próprio) e a derrubada é por GRUPO (TERM, KILL se preciso) —
# some a varredura do /proc. Previsão nominal: tudo como na
# Run #31, com o 3f verde por inteiro (HEALTH=200 em poucas
# tentativas, PIDFILE=presente, ENCERRADO=sim, log gravado).
# Run #33 (23/12/2026): REPRODUÇÃO do defeito nº 17 da demo no Render +
# DEFESA permanente (ambiente Render no passo 3f). O deploy
# dep-dclku9bl550s73ckb0t0 (Render, sobre a master 4590368f, 23/12
# 01:33, 15m23s) morreu no health check interno: o Puma subia e ouvia
# na 10000 (a correção do pidfile funcionou), mas TODA requisição —
# o GET /health do health check, a cada ~5 s — levantava
# "NoMethodError: undefined method 'tagged' for an instance of
# Logger::Formatter" (o Puma registra: Rack app ("GET /health" - ...))
# até o timeout do Render. O passo 3f da Run #32 subia o MESMO app em
# production pelo script real e o /health respondia 200 — o delta é o
# AMBIENTE: o Dockerfile do app (lido no remoto, master 4590368f)
# carrega ENV RAILS_LOG_TO_STDOUT=true na imagem final, variável que
# nem a imagem da harness nem os passos 3e/3f punham. Com ela, o
# production.rb:144-148 executa o ramo do STDOUT:
# ActiveSupport::TaggedLogging.new envolve o logger e ESTENDE o
# formatter que ele tem na hora (activesupport 7.1.6,
# tagged_logging.rb: self.new clona o logger, clona e estende
# logger.formatter, e estende o logger), e a linha SEGUINTE troca o
# formatter por config.log_formatter (production.rb:138 — um
# ::Logger::Formatter.new puro, nunca estendido). Como
# config.log_tags = [:request_id] (production.rb:67), o
# Rails::Rack::Logger (railties 7.1.6) chama
# logger.tagged(request_id) a cada request: o logger responde a
# :tagged (foi estendido), mas TaggedLogging#tagged delega a
# formatter.tagged — que NÃO existe no formatter trocado. O
# middleware Rails::Rack::Logger fica ANTES do ActionDispatch::SSL
# na pilha, então até a requisição SEM X-Forwarded-Proto do health
# check interno morre no tagged, em vez de receber o 308. Sem a
# variável (harness até a Run #32), o ramo não executa e o /health
# responde — o delta fecha dos dois lados. PROVA DIRIGIDA no host
# (Ruby 3.3.0 + activesupport 7.1.6 reais, fora do Actions): as
# linhas exatas do production.rb reproduzem o NoMethodError
# idêntico ao do deploy; com o formatter atribuído ANTES do wrap —
# a ordem do template canônico da própria 7.1.6
# (Logger.new(STDOUT).tap { formatter = ::Logger::Formatter.new }
# .then { TaggedLogging.new(logger) }) — o tagged funciona e a tag
# [request_id] sai na linha com o formatter puro. (O bloco do app é
# a forma pré-7.1, escrita à mão; o template da 7.1.6 já nasce com
# a ordem certa.)
# ESTA RUN É SÓ HARNESS (app intocado): o passo 3f passa a subir
# com o ambiente equivalente ao do Render — RAILS_LOG_TO_STDOUT=
# true (do Dockerfile), MAILER_PROTOCOL=https e MALLOC_ARENA_MAX=2
# (do render.yaml), RENDER=true e RENDER_EXTERNAL_HOSTNAME=
# wine-recommender-h3bi.onrender.com (injetadas pelo Render; as
# sondas passam a enviar o Host público, que é o que a borda
# entrega — sem ele, com o hostname em config.hosts, o
# HostAuthorization rejeitaria o localhost por artefato da
# harness, não pela classe em teste) — e ganha a sonda DIRETA:
# HTTP puro na porta, SEM X-Forwarded-Proto (o jeito que o health
# check interno do Render bate), além da sonda atual com o
# cabeçalho. O veredito do 3f passa a exigir: HEALTH=200 (com
# cabeçalho) + PIDFILE=presente + DEMO_START_ERRO_TAGGED=nao (a
# assinatura do defeito, varrida no log da partida; a espera da
# sonda para cedo quando ela aparece) + HEALTH_DIRETO em
# {200, 308} (308 = o force_ssl respondendo; 500 com
# ERRO_TAGGED=sim é o defeito). A PORT do passo segue 3002
# (própria; o Render injeta 10000 — o número não é o mecanismo) e
# a conexão segue a discreta DB_* do serviço prova (divergência
# nomeada desde a Run #30; nem o load do environment nem o caminho
# do request dependem da fonte da string de conexão). O passo 3e
# NÃO muda: sem request, o tagged nunca é chamado — o prepare de
# produção passou no próprio deploy do Render com o defeito vivo.
# Previsão nominal DESTA run (é reprodução): suíte 92/92 nas duas
# execuções, prepare/boot/HTTP e smoke de produção verdes como na
# Run #32, e o 3f VERMELHO pelo defeito nº 17 —
# DEMO_START_ERRO_TAGGED=sim, DEMO_START_HEALTH_DIRETO=500, a
# sonda com cabeçalho presa em 500 até a varredura achar o erro no
# log, DEMO_START_OK=nao e o veredito NÃO PROVADO só pelo 3f. Se o
# 3f ficar verde SEM a correção do app, a causa medida está
# errada e a rodada para com o desvio nomeado. A correção (a ordem
# das linhas no production.rb) entra na Run #34, sob esta mesma
# harness.
# Run #34 (23/12/2026): CORREÇÃO do defeito nº 17 (a ordem do logger no
# production.rb) sob a harness da Run #33. A Run #33 REPRODUZIU o
# defeito no passo 3f em modo Render: suíte 92/92, prepare/boot/HTTP e
# smoke de produção verdes, e o 3f com DEMO_START_ERRO_TAGGED=sim,
# DEMO_START_HEALTH=500 (sonda com X-Forwarded-Proto, parada cedo na
# 4ª tentativa pela varredura do log), PIDFILE=presente, processo
# vivo e encerrado — e o log da partida com a linha idêntica à do
# deploy do Render: 'Rack app ("GET /health" - (127.0.0.1)):
# #<NoMethodError: undefined method 'tagged' for an instance of
# Logger::Formatter>'. DEMO_START_OK=nao, veredito NÃO PROVADO só
# pelo 3f — a previsão nominal da Run #33, cumprida.
# CORREÇÃO DE LEITURA que a Run #33 mediu (fica registrada, não
# editada na nota da #33): a nota anterior dizia que o
# Rails::Rack::Logger fica ANTES do ActionDispatch::SSL e que até a
# requisição sem cabeçalho morreria no tagged. Medido o contrário
# nesse ponto: a sonda DIRETA (sem X-Forwarded-Proto) respondeu 308
# MESMO com o defeito vivo — o SSL redireciona ANTES de o request
# chegar ao Logger. Quem morre no tagged é o request que PASSA pelo
# SSL (X-Forwarded-Proto: https) — que é o formato que a borda do
# Render entrega e, pelo log do próprio deploy (a exceção repetida
# nas batidas do health check), o formato em que o health check
# interno chega. Os discriminadores da classe no 3f são, portanto, a
# sonda COM cabeçalho + o DEMO_START_ERRO_TAGGED; a sonda direta
# entra no veredito como prova de que o app RESPONDE ao hit sem
# cabeçalho (308 do force_ssl), não como discriminadora do defeito.
# A CORREÇÃO (nesta rodada, master + espelho): em
# config/environments/production.rb, no ramo do
# RAILS_LOG_TO_STDOUT, o formatter passa a ser atribuído ANTES do
# wrap do TaggedLogging — logger = ActiveSupport::Logger.new
# (STDOUT); logger.formatter = config.log_formatter; config.logger
# = ActiveSupport::TaggedLogging.new(logger) — a ordem canônica do
# template da 7.1.6, com o mecanismo comentado no próprio bloco.
# Nenhuma outra linha do app muda; Gemfile/lock intactos. Previsão
# nominal DESTA run: tudo verde como na Run #32, e o 3f em modo
# Render verde — DEMO_START_HEALTH=200, DEMO_START_ERRO_TAGGED=nao,
# DEMO_START_HEALTH_DIRETO=308 (o force_ssl respondendo ao hit sem
# cabeçalho), DEMO_START_PIDFILE=presente, DEMO_START_OK=sim e o
# veredito FUNÇÃO PROVADA. Segue de fora, nomeado e INTOCADO, o
# achado irmão: o processo do Sidekiq morre no boot com
# 'uninitialized constant
# SidekiqScheduler::SidekiqSchedulerServerMiddleware' — decisão
# pendente do Guilherme, item próprio.
# Run #35 (23/12/2026): REPRODUÇÃO + MEDIÇÃO dos itens A e B da
# ampliação de escopo (ordem dele, ~02:17) — L1 (Sidekiq morto sem
# supervisão) e L3 (trabalho pesado serializado no start), da
# auditoria de documentação registrada no manifest.md. ESTA RUN É
# SÓ HARNESS (app intocado): o passo 3f ganha as asserções e as
# medições que os dois itens exigem, roda contra o app COMO ESTÁ, e
# a previsão nominal é ele VERMELHO nas asserções novas — essa é a
# reprodução. A correção entra na Run #36 sob esta mesma harness.
# DIAGNÓSTICO DO ITEM A, na fonte primária (artefatos publicados
# das gems, desempacotados e varridos nesta rodada): a constante
# SidekiqScheduler::SidekiqSchedulerServerMiddleware NÃO EXISTE na
# sidekiq-scheduler 6.0.2 instalada (grep no artefato: zero
# ocorrências de "ServerMiddleware"; idem nos artefatos 2.2.2 e
# 3.1.0 conferidos) — a gem se autorregistra pelo próprio
# lib/sidekiq-scheduler.rb (Sidekiq.configure_server +
# config.on(:startup), linhas 11-13 da 6.0.2), sem middleware
# manual nenhum; o README da 6.0.2 nem menciona middleware, e a
# agenda mora na seção :scheduler: da config do Sidekiq. O
# config/initializers/sidekiq.rb do app carrega DUAS referências a
# APIs inexistentes nas gems instaladas: o chain.add da constante
# (linha 4 — é ela que mata o worker no boot, porque
# configure_server só executa em processo servidor; o processo web
# nunca tropeçou nela) e o config.schedule_file= (linha 6 —
# método que não existe NEM no sidekiq 7.3.9 NEM na
# sidekiq-scheduler 6.0.2, grep nos dois artefatos; hoje é inerte
# só porque config/sidekiq_scheduler.yml não existe no repo — é a
# próxima mina do mesmo tipo se o arquivo aparecer). A correção
# (Run #36) remove as duas referências e mantém o config.redis.
# ITEM B, premissa verificada por leitura (master 16ffc167):
# HealthChecksController#index é RASO (render json, sem banco nem
# Redis; ApplicationController só tem authenticate_user!, pulado
# na rota) — a porta pode abrir ANTES do prepare sem a sonda do
# Render tocar dependência fria. E a spec oficial do Blueprint
# (render.com/docs/blueprint-spec, lida em 23/12/2026) confirma o
# initialDeployHook pra web services (sem exclusão de Docker):
# "runs this command after a service's first successful deploy...
# only once per service instance" — o serviço da demo NUNCA teve
# deploy com sucesso, então o próximo deploy Live é o primeiro e o
# gancho dispara nele. Desenho da correção (Run #36): hook com
# db:prepare + demo_setup (uma vez, pós-primeiro-deploy);
# bin/demo-start.sh reescrito — Puma e Sidekiq sobem PRIMEIRO sob
# um supervisor bash honesto (o trap ... EXIT atual é código
# morto: o exec substitui o bash; no desenho novo, a morte de
# QUALQUER filho derruba o serviço com o motivo no log, pro Render
# reiniciar — fila morta em silêncio atrás de serviço "Live" é a
# classe que a L1 nomeia), e o setup (db:prepare + demo_setup,
# idempotentes) roda PÓS-BOOT em paralelo, com o desfecho gravado
# em tmp/demo-setup-status.txt e nomeado no log, sem bloquear a
# porta. O comportamento da demo se mantém: instância nova termina
# com conta demo + relatório disponíveis.
# O QUE O 3F GANHA NESTA RUN (e passa a exigir no veredito):
# DEMO_START_TEMPO_PORTA_S (do lançamento do demo-start ao
# primeiro /health 200 — a medida "antes" da L3, sob o script
# serializado atual); DEMO_START_PORTA_ANTES_DO_SETUP (o arquivo
# de status do setup já dizia "ok" quando a porta abriu? no
# desenho atual o arquivo nem existe: porta SEMPRE depois do
# setup); DEMO_START_SIDEKIQ_VIVO e DEMO_START_JOB_FILA (runner de
# conferência: espera a conta demo, lê o Sidekiq::ProcessSet no
# Redis e enfileira um GenerateReportJob DE VERDADE via
# perform_async, esperando o status do relatório virar completed —
# executado — ou estourar o prazo — nao-executou); RSS dos dois
# processos pelo /proc (classificação pelo título do processo —
# "puma ..."/"sidekiq ..." —, que o cmdline do próprio shell do
# exec não casa; a lição da Run #31), com o teto de 512 MB nomeado
# ao lado (medição, NÃO portão: quem decide é a leitura, e a
# harness não é o Render); DEMO_START_SETUP_STATUS (o desfecho do
# setup pós-boot, esperado pelo passo); e o teste de SUPERVISÃO:
# com o worker vivo, o passo o derruba (TERM no pid do título
# "sidekiq ...") e exige o serviço INTEIRO fora do ar em seguida
# (DEMO_START_SUPERVISAO=derrubou-tudo) — no desenho atual, sem
# worker vivo, o teste registra sem-worker-vivo. O veredito do 3f
# passa a exigir, além do que já exigia: SIDEKIQ_VIVO=sim +
# JOB_FILA=executado + SETUP_STATUS=ok + SUPERVISAO=
# derrubou-tudo. Previsão nominal DESTA run: suíte, prepare/boot/
# HTTP, smoke e as asserções antigas do 3f verdes como na Run #34;
# as novas VERMELHAS — SIDEKIQ_VIVO=nao (ProcessSet 0: o worker
# morre no boot), JOB_FILA=nao-executou (o job fica parado na fila
# os 120 s da espera), SETUP_STATUS=sem-arquivo, SUPERVISAO=
# sem-worker-vivo, RSS_SIDEKIQ_KB=0 — e DEMO_START_OK=nao, NÃO
# PROVADO só pelas asserções novas. Se elas ficarem verdes SEM a
# correção, o diagnóstico está errado e a rodada para nomeando.
# Run #36 (23/12/2026): CORREÇÃO dos itens A (L1) e B (L3) sob a
# harness da Run #35. A Run #35 REPRODUZIU os dois itens no 3f:
# suíte 92/92, prepare/boot/HTTP, smoke e as asserções antigas do
# 3f verdes; as novas VERMELHAS como previsto —
# DEMO_START_SIDEKIQ_VIVO=nao, DEMO_START_JOB_FILA=nao-executou
# (o runner enfileirou o relatório nº 2 e ele ficou "pending" os
# 120 s inteiros: fila morta com o serviço de pé, a falha exata da
# L1), DEMO_START_SETUP_STATUS=sem-arquivo, DEMO_START_SUPERVISAO=
# sem-worker-vivo, DEMO_START_RSS_SIDEKIQ_KB=0 — e as medidas
# "antes" da L3: DEMO_START_TEMPO_PORTA_S=8 (partida serializada:
# prepare + setup + Puma antes da porta, na harness de banco local
# e CPU cheia — piso, não o número do Render) e
# DEMO_START_PORTA_ANTES_DO_SETUP=nao. RSS do Puma sozinho:
# 159.872 KB (~156 MB) dos 524.288 KB do teto — a nota de memória
# da L1 ganha o primeiro número medido. DEMO_START_OK=nao, NÃO
# PROVADO só pelas asserções novas.
# DOIS achados da própria harness na Run #35, corrigidos NESTA:
# (1) o runner da fila leu JOB_PROCESSSET_ERRO=NameError —
# Sidekiq::ProcessSet mora em sidekiq/api, que um runner comum NÃO
# carrega (quem carrega é o launcher do servidor); a conclusão da
# #35 estava certa por outra via (o worker morto não registra
# processo nenhum), mas sem o require a leitura marcaria nao até
# com o worker vivo. O runner ganha require "sidekiq/api" no topo.
# (2) nada — o resto das medições se comportou como desenhado.
# A CORREÇÃO (nesta rodada, master + espelhos): (a)
# config/initializers/sidekiq.rb — removidas as DUAS referências a
# APIs inexistentes nas gems instaladas (o chain.add da constante
# SidekiqSchedulerServerMiddleware, que não existe na
# sidekiq-scheduler 6.0.2 — grep no artefato publicado — e o
# config.schedule_file=, que não existe nem no sidekiq 7.3.9 nem
# na 6.0.2), mantido o config.redis dos dois blocos, com o
# mecanismo comentado no arquivo; (b) bin/demo-start.sh REESCRITO
# no desenho L1+L3: Puma e Sidekiq sobem PRIMEIRO como filhos
# supervisionados (sem exec: o script é o supervisor — a morte de
# qualquer filho derruba o serviço com o motivo no log e código de
# falha, pro Render reiniciar; o desligamento por TERM é repassado
# pros dois e esperado, dentro do default de 30 s da spec), e o
# setup (db:prepare + demo_setup, idempotentes) roda PÓS-BOOT em
# paralelo, gravando o desfecho em tmp/demo-setup-status.txt sem
# bloquear a porta e sem derrubar quem já serve se falhar; (c)
# render.yaml ganha o initialDeployHook (db:prepare + demo_setup,
# uma vez após o primeiro deploy com sucesso — spec do Blueprint
# conferida ao vivo; este serviço nunca teve deploy com sucesso,
# então o gancho dispara no primeiro Live; o pós-boot do start é a
# rede idempotente que cobre os boots seguintes e migration nova).
# Previsão nominal DESTA run: tudo verde como na Run #34, e o 3f
# com DEMO_START_SIDEKIQ_VIVO=sim (ProcessSet ≥ 1),
# DEMO_START_JOB_FILA=executado (o relatório enfileirado conclui
# pelo worker), DEMO_START_SETUP_STATUS=ok,
# DEMO_START_SUPERVISAO=derrubou-tudo (o TERM só no worker derruba
# o serviço inteiro), DEMO_START_PORTA_ANTES_DO_SETUP=sim e
# DEMO_START_TEMPO_PORTA_S MENOR que os 8 s da Run #35 (a porta não
# espera mais prepare+setup), RSS dos dois processos medido contra
# o teto de 524.288 KB, DEMO_START_OK=sim e o veredito FUNÇÃO
# PROVADA. Limites que seguem nomeados: a prova roda na imagem da
# harness (não na do Render) e o initialDeployHook em si só se
# prova no deploy real — o que a prova cobre é o caminho do start,
# que é o comportamento de todo boot.
# Run #37 (23/12/2026): passo 3g NOVO — sondas AUTENTICADAS em modo
# produção. ESTA RUN É SÓ HARNESS (app intocado): ela REPRODUZ três
# defeitos medidos na demo VIVA (deploy sobre a master 90b64bd4), que
# nenhum passo anterior exercitava — a prova não autenticava nada: o
# smoke (3d) é anônimo e o 3f só sonda /health e a fila.
# DEFEITO A — a tela de preferências responde 500: log do Render, GET
# /user_preferences/6/edit, 2× idêntico: ActionView::Template::Error
# (undefined method 'user_path') em
# app/views/user_preferences/edit.html.erb:6 — o form_with(model:
# @user) infere user_path, rota inexistente (não há resources :users;
# as rotas são as do Devise + resources :user_preferences). É nesta
# tela que mora o critério de aceite da demo (mudar
# max_price/min_rating e ver a sugestão mudar).
# DEFEITO B — o cadastro "congela": o log mostra POST /users 3×
# completando 200 OK em ~1,9 s, sem exceção, re-renderizando o form
# (erro de validação) em formato TURBO_STREAM — e no navegador o
# botão trava, sem navegar e sem mostrar erro (medido 2×; o dono
# bateu no mesmo). Duas camadas, medidas por leitura: (1) app/views
# NÃO tem diretório devise/ — o form servido é o da gem 4.9.4, que só
# pede e-mail e senha; o User valida :name presence (regra de
# produto testada — user_spec a assevera) e o ApplicationController
# NÃO tem configure_permitted_parameters: o cadastro servido JAMAIS
# satisfaz a validação de nome. A validação que falha é "Name can't
# be blank" — por desenho do app, não por insumo do visitante. (2) O
# initializer do Devise não tem as linhas config.responder do
# template da própria 4.9.4 (seção "Hotwire/Turbo configuration",
# linhas 299–306 do template do gerador, lidas na fonte primária):
# sem error_status :unprocessable_entity, a falha responde 200 e o
# Turbo não aplica a página de volta — o erro está no corpo e não
# aparece. A sonda (b) separa as camadas: cadastro SEM nome com os
# insumos exatos do teste do dono (e-mail com plus
# contato.gcsolutions+winedemo@gmail.com, senha DemoTeste123!) tem
# de nomear a validação que falha; cadastro inválido deliberado
# (senha curta + confirmação distinta, COM nome) idem; e cadastro
# válido completo (COM user[name] nos parâmetros) prova a camada do
# sanitizer — sem o permit, o nome é descartado na entrada e ele
# falha igual aos outros dois.
# DEFEITO C — placeholder cru: em /recommendations o preço renderiza
# o texto literal ${{ recommendation.wine.price }} (interpolação
# estilo Vue/Angular dentro de template ERB); a mesma linha existe
# em app/views/wines/show.html.erb (${{ @wine.price }}) — varredura
# arquivo a arquivo de app/views inteiro: são os ÚNICOS dois ${{ do
# app. O formato do restante do app é $<%= ...price %> (wines/
# _wine_card.html.erb:20).
# O PASSO 3g: sobe a partida real de novo (porta própria 3003, o
# mesmo ambiente equivalente ao do Render do 3f) e sonda
# AUTENTICADO, com cookie jar e token CSRF de verdade: login da
# conta demo; (a) GET da tela de edição de preferências → status,
# os campos Maximum Price/Minimum Rating e a action do form; (b) os
# três POSTs de cadastro acima, com o Accept que o Turbo envia;
# (c) GET /recommendations e GET /wines/:id logados → status,
# ausência de ${{ e preço formatado. O veredito passa a exigir
# WEB_PROVAS_OK=sim.
# Previsão nominal DESTA run (reprodução): tudo verde como na Run
# #36, e o 3g VERMELHO nas três frentes — (a)
# WEB_PREF_EDIT_STATUS=500; (b) WEB_CADASTRO_TESTE_STATUS=200 com a
# mensagem do nome no corpo (a validação nomeada, invisível na
# prática), WEB_CADASTRO_INVALIDO_STATUS=200,
# WEB_CADASTRO_VALIDO_ENTROU=nao (o sanitizer descarta o nome);
# (c) WEB_RECOMENDACOES_PLACEHOLDER=presente e
# WEB_VINHO_PLACEHOLDER=presente. WEB_PROVAS_OK=nao e o veredito
# NÃO PROVADO só pelo 3g. Se alguma sonda ficar verde SEM correção
# do app, o diagnóstico daquela frente está errado e a rodada para
# nomeando.
# Run #38 (23/12/2026): CORREÇÃO dos três defeitos + dois ajustes de
# fidelidade da harness que a Run #37 expôs. O que a #37 mediu:
# suíte 92/92 e smoke verdes; o 3g vermelho — mas por DOIS motivos
# que eram da SONDA, não do app, e que escondiam os defeitos reais:
# (1) a imagem da harness nunca precompila assets, e em produção
# (config.assets.compile=false — comentário do próprio Dockerfile
# do app) toda página com layout estoura no stylesheet_link_tag:
# a página de login respondeu 500, nenhum token CSRF existiu, e os
# três POSTs de cadastro caíram no 422 genérico de token do Rails,
# sem error_explanation nenhum. O 3g agora precompila antes de
# subir (a sonda se iguala à imagem publicada) e rebaixa a flag
# Secure SÓ no jar local (o curl em http puro não devolve cookie
# Secure; o navegador em https de ponta a ponta não tem o
# problema). (2) o 3f mediu a corrida do boot: /health às 06:37:11
# e o "Booted Rails" do Sidekiq às 06:37:12 — a varredura de
# títulos rodou antes de o worker existir como "sidekiq ..." e o
# runner da fila não achou a conta que o setup criaria segundos
# depois; o 3f agora ESPERA a prontidão (status do setup fora de
# "rodando" + ProcessSet ≥ 1) antes de varrer e enfileirar.
# OS TRÊS CONSERTOS do app (master + espelhos):
# A) user_preferences/edit.html.erb: form_with(model: @user, url:
# user_preference_path(@user)) — some a inferência de user_path,
# ficam o escopo user[...] e o destino do update.
# B) camada 1: view do app app/views/devise/registrations/new
# (a da gem 4.9.4 + o campo :name que a regra de produto exige) e
# configure_permitted_parameters no ApplicationController
# (permit :name no sign_up — sem ele o sanitizer descartava o nome
# e nenhum cadastro se completava); camada 2: as duas linhas
# config.responder do template da própria 4.9.4 no initializer do
# Devise (error_status :unprocessable_entity, redirect_status
# :see_other) — a falha de validação volta a ser 422, que é o que
# o Turbo aplica, e o erro APARECE no form.
# C) recommendations/index e wines/show: ${{ ... }} vira
# $<%= ... %> no formato do restante do app (wines/_wine_card).
# Previsão nominal DESTA run: tudo verde como na Run #36, o 3f com
# DEMO_START_WORKER_PRONTO=sim antes das medições, e o 3g com
# WEB_SIGNIN_STATUS=200, WEB_TOKEN_LOGIN=presente, WEB_LOGIN=ok,
# WEB_PREF_EDIT_STATUS=200 com campos e action certos,
# WEB_CADASTRO_INVALIDO_STATUS=422 com erro visível,
# WEB_CADASTRO_TESTE_STATUS=422 com erro visível e
# WEB_CADASTRO_TESTE_MSG_NOME=sim (a validação que o teste do dono
# disparava, agora NOMEADA na tela: sem o nome, o cadastro não
# fecha — e o form corrigido tem o campo), WEB_CADASTRO_VALIDO_
# ENTROU=sim, e recomendações/ficha sem ${{ e com preço formatado.
# WEB_PROVAS_OK=sim e o veredito FUNÇÃO PROVADA.
# Run #39 (23/12/2026): DIAGNÓSTICO do 422 dos POSTs (só harness —
# app intocado). A Run #38 provou os consertos onde a sonda alcança
# sem POST: suíte 92/92, smoke verde, 3f verde inteiro (com a
# prontidão nova) e a ficha do vinho renderizando 200 SEM o ${{
# (defeito C morto na página pública). Mas login e os três
# cadastros seguiram 422 genérico — já com assets precompilados,
# página de login 200 e token extraído presente. As hipóteses de
# extração, de credencial (o demo_setup fixa demo12345 — lido na
# fonte) e da mecânica do jar (provada fora da harness com um
# servidor de brinquedo: o flip da flag Secure faz o curl devolver
# o cookie) estão descartadas por medição; falta o corpo da
# resposta e o log do servidor pros POSTs. Esta run instrumenta o
# 3g: título da resposta de cada POST (a página 422 do Rails se
# anuncia no <title>; o re-render do Devise traz o layout), tamanho
# do token, domínios/nomes dos cookies do jar (sem valores), dois
# controles de login (token da meta csrf-token; cookie de sessão
# como header explícito, fora do jar) e as linhas Started POST/
# Completed 422/CSRF do log do servidor. Previsão: WEB_PROVAS_OK
# segue nao nesta run — ela existe pra nomear a camada exata do
# 422; o conserto da sonda (ou do app, se o log o incriminar) entra
# na run seguinte com a previsão refeita.
# Run #40 (23/12/2026): DIAGNÓSTICO 2 do 422 (só harness). A Run
# #39 nomeou a camada com prova: o log do servidor registra
# ActionController::InvalidAuthenticityToken pros POSTs, o token
# extraído é real (86 caracteres) — e o JAR DE COOKIES ESTÁ VAZIO
# depois do GET da página de login: o cookie de sessão nunca é
# guardado pelo curl, então nenhum POST leva sessão e o token (que
# é amarrado a ela) nunca confere. Falta um dado: o Set-Cookie cru
# da resposta. Esta run o imprime (valor redigido, atributos
# visíveis) e roda o controle B2 — o POST de login com o cookie
# tirado do header da resposta, fora do jar: se entrar (302), a
# sessão e o token estão certos e a sonda passa a carregar a
# sessão pelo header (ou corrige o jar pelo atributo nomeado); se
# cair em 422 também, a sessão do GET não é a que o POST consulta
# e a investigação muda de camada. WEB_PROVAS_OK segue nao por
# desenho nesta run.
# Run #41 (23/12/2026): a sonda 3g carrega a SESSÃO À MÃO — o
# último ajuste de fidelidade, com o mecanismo provado nas Runs
# #39/#40: o servidor manda o Set-Cookie completo (path=/; secure;
# httponly; samesite=lax), mas o curl da imagem da harness o
# DESCARTA ao guardar (a flag Secure sobre a conexão http local —
# o jar ficou com 131 bytes, só o cabeçalho), e sem a sessão o
# token CSRF nunca confere: InvalidAuthenticityToken em todo POST,
# com token e credenciais certos o tempo todo. O controle da #40
# (cookie passado como header explícito) respondeu 303 no login.
# O web_provas.sh agora captura o Set-Cookie de cada resposta e o
# devolve no header Cookie da seguinte — o papel que o navegador
# faz sozinho em https de ponta a ponta. Os controles de
# diagnóstico das Runs #39/#40 saem (cumpriram o papel); o passo
# volta à forma desenhada. Previsão nominal: tudo verde como na
# Run #38, e o 3g inteiro verde — login 303 e WEB_LOGIN=ok,
# preferências 200 com campos e action, inválido e teste 422 com
# o erro visível (o teste nomeando o nome que falta), válido
# entrando, recomendações e ficha sem ${{ e com preço formatado.
# WEB_PROVAS_OK=sim e o veredito FUNÇÃO PROVADA — a correção nº 5
# fecha com os três defeitos provados mortos na harness.
# Run #42 (23/12/2026): DIAGNÓSTICO do 500 restante (só harness —
# app intocado). A Run #41 provou a sessão à mão e, com ela, os
# defeitos B e C mortos por inteiro (inválido 422 com as duas
# mensagens; o teste do dono 422 nomeando "Name can't be blank";
# válido 303 entrando; recomendações e ficha 200 sem ${{ e com
# preço) — e isolou o defeito A: com o form_with corrigido, a tela
# de preferências AINDA responde 500, agora autenticada: a exceção
# mudou de linha (a da inferência morreu; outra mora mais abaixo
# na view, que nunca renderizou além da linha 6 em produção). O
# controller está conferido (define @grape_types/@regions). Esta
# run torna permanente no 3g o trecho da exceção do log do
# servidor pra essa tela — a causa exata entra no resultado e o
# conserto vem na run seguinte, com a previsão refeita.
# Run #43 (23/12/2026): CONSERTO final do defeito A + a sonda (a)
# ganha o update de verdade. A Run #42 nomeou a segunda camada do
# defeito com a exceção no log: ActionView::Template::Error
# (undefined method `preferences[grape_types]' for an instance of
# User) — os helpers do builder (collection_check_boxes e
# number_field) com método :"preferences[...]" chamam public_send
# nesse nome, que o User não tem; e o nome de campo que gerariam
# (user[preferences[grape_types]]) nem casaria com o permit
# aninhado do controller (user[preferences][grape_types]). A view
# nunca tinha renderizado além da linha 6 em produção, então a
# camada ficou escondida atrás da inferência do user_path. O
# conserto: os quatro campos de preferências viram helpers com o
# nome explícito user[preferences][...] (check_box_tag com o
# estado lido de @user.preferences, hidden_field_tag vazio como o
# collection emitiria, number_field_tag com o valor atual) —
# campos, rótulos, valores e o destino do update intactos. A
# sonda (a) passa a exercitar o caminho inteiro: PATCH com
# max_price=999 e a releitura da tela com o valor gravado, e os
# nomes user[preferences][...] pinados no HTML. Previsão nominal:
# tudo verde como na Run #42, e WEB_PREF_EDIT_STATUS=200,
# WEB_PREF_CAMPOS=sim, WEB_PREF_FORM_ACTION=ok,
# WEB_PREF_CAMPOS_NOMES=sim, WEB_PREF_UPDATE_STATUS=302,
# WEB_PREF_UPDATE_VALOR=sim — WEB_PROVAS_OK=sim, FUNÇÃO PROVADA,
# e a correção nº 5 fecha com os três defeitos mortos na harness.
# Run #44 (23/12/2026): REPRODUÇÃO da correção nº 6 (só harness —
# app intocado). Os testes ao vivo do dono na demo em produção
# (23/12 ~05:00–05:10, conta nova "Teste Contraste") mediram o que
# a correção nº 5 não cobria: o motor NÃO sugere pelas variáveis.
# (6a) Na tela de preferências, uvas/regiões marcadas e salvas
# ("Preferences updated successfully") voltam DESMARCADAS na
# releitura — os números salvam, os arrays de checkboxes não (a
# sonda (a2) da Run #43 testou o PATCH dos escalares; os arrays
# ficaram fora). (6b) Conta nova com max_price=120 e min_rating=4.0
# GRAVADOS gerou os MESMOS 10 vinhos da conta demo (150/3.5): 7 de
# 10 acima de $120 e 7 de 10 abaixo de 4.0 — o motor pontua tudo
# por cosseno e devolve o top-10 sem filtro, e o "Within your price
# range" é decorativo. (6c) Regenerar na mesma conta não substitui
# a lista (find_or_create_by). Minoria (i): com 0 recomendações, a
# página mostra "Average Score: %" sem número. O passo 3g ganha a
# seção (d) — o motor pelas variáveis, na conta do cadastro válido
# da sonda (b3): (d0) a média com 0 recomendações; (d1) um vinho
# elegível aos limites 120/4.0 lido do catálogo por runner (o alvo
# determinístico da rodada); (d2) o PATCH COMPLETO das
# preferências (números + uva + região do alvo) e a releitura com
# as caixas marcadas (e uma não escolhida desmarcada); (d3) a
# geração apertada pela tela, com a lista lida dos cartões: todo
# preço ≤ 120, toda nota ≥ 4.0, o alvo presente e o porquê dele
# com as duas cláusulas de casamento (uva e região); (d4) a troca
# pras preferências frouxas (500/2.5, sem uvas/regiões) e a
# regeneração na MESMA conta: a lista tem de MUDAR e continuar com
# ≤ 10 (sem acumular); (d5) o sinal de score por runner: dois
# usuários descartáveis com os mesmos números, um com a uva/região
# do alvo e outro sem — o score do alvo tem de ser MAIOR com a
# preferência. O veredito passa a exigir a seção (d) inteira.
# Previsão nominal DESTA run (reprodução, app ainda sem conserto):
# suíte 92/92 ×2 e os passos antigos verdes; o 3g VERMELHO na seção
# (d) — WEB_PREF_COMPLETA_UVAS=nao e WEB_PREF_COMPLETA_REGIOES=nao
# (6a), WEB_GER_TIGHT_PRECOS_OK=nao e WEB_GER_TIGHT_NOTAS_OK=nao
# (6b), WEB_GER_TIGHT_PORQUE=nao, WEB_GER_REGEN_COUNT_OK=nao (6c —
# a lista acumula além de 10) ou WEB_GER_REGEN_MUDOU=nao,
# WEB_GER_SINAL_SCORE=nao e WEB_MEDIA_ZERO=quebrado (minoria i).
# WEB_PROVAS_OK=nao e o veredito NÃO PROVADO só pela seção (d) —
# os três defeitos (e a minoria) medidos na harness antes de
# qualquer conserto, na régua da casa.
# Run #45 (23/12/2026): CONSERTO da correção nº 6 + dois ajustes
# de fidelidade da sonda que a Run #44 expôs. A #44 reproduziu os
# três defeitos no padrão exato (UVAS/REGIOES=nao com o PATCH 302
# e os números gravados; a geração apertada com 8 de 10 preços
# acima de 120 → PRECOS_OK/NOTAS_OK=nao; a regeneração ACUMULANDO
# pra 12 → COUNT_OK=nao; SINAL vazio — o alvo elegível fora do
# top-10 nas duas contas descartáveis; MEDIA_ZERO=quebrado). Os
# consertos do app: (6a) o permit das preferências declara os
# arrays COMO arrays ({ grape_types: [], regions: [],
# flavor_profile: [] }) e limpa a string vazia do campo oculto —
# antes, declarados escalares, o Strong Parameters os descartava
# e o update substituía o preferences só com os números; (6b)
# max_price/min_rating viram FILTROS duros antes da pontuação,
# uvas/regiões somam +10 cada no score quando casam, e os porquês
# leem as listas limpas (preço só com max_price salvo) — com o
# filtro, todo porquê listado é verdadeiro por construção; (6c)
# gerar apaga a lista do usuário e cria a nova numa transação
# (delete_all + create!), com desempate determinístico por id —
# se menos de 10 passarem nos filtros, entram os que passam;
# (minoria i) a média sem recomendações mostra "—" em vez de "%"
# pelado; (minoria ii) o bundle JS do Bootstrap sai do layout —
# ele duplicava a instância do importmap e o clique nos menus
# abria e fechava no mesmo gesto; o application.js importa o
# namespace (import * as bootstrap) e a sonda registra a medição
# WEB_BOOTSTRAP_FONTES_JS (fontes .js distintas do Bootstrap na
# página servida: 2 antes, 1 agora — medição, não portão: o clique
# em si só se prova em campo). Ajustes da sonda: (1) o parsing das
# NOTAS lia também o "5" do "/5" (20 valores pra 10 cartões — a
# contagem nunca fecharia nem com o motor certo); agora extrai só
# a nota de cada cartão. Previsão nominal: suíte 92/92 ×2 e tudo
# verde, com a seção (d) inteira em sim — PATCH completo 302 com
# números e caixas relidos, geração apertada só com elegíveis
# (total = os que passam nos filtros, alvo presente com o porquê
# duplo), regeneração trocando a lista com ≤ 10, SINAL com o score
# do alvo MAIOR na conta com a preferência, MEDIA_ZERO=ok e
# WEB_PROVAS_OK=sim — FUNÇÃO PROVADA, a correção nº 6 fecha com
# os três defeitos mortos na harness.
# Este script sempre sai com exit 0: o veredito vai no resultado.md.
set -u
cd "$(dirname "$0")/.."
mkdir -p prova/logs
RES=prova/resultado.md
COMPOSE_PROVA="docker compose -f docker-compose.yml -f docker-compose.prova.yml"
RUN_URL="${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:-MacielG/WineRecommender}/actions/runs/${GITHUB_RUN_ID:-local}"

{
  echo "# Prova WineRecommender — resultado"
  echo
  echo "- Data (UTC): $(date -u '+%Y-%m-%d %H:%M:%S')"
  echo "- Execução: $RUN_URL"
  echo "- Branch: prova-wine"
  echo
} > "$RES"

# Grava no resultado.md o trecho onde a exceção de um passo é ANUNCIADA
# (classe + mensagem + primeiras linhas do trace), não só a cauda do log.
# Correção da Run #5: as caudas gravadas mostravam apenas os frames internos
# do Rails (railties/run_initializers/load_tasks) — a linha da exceção ficava
# fora do resultado.md e o erro de inicialização ficou sem nome medido, preso
# no artefato de logs. A partir da Run #6, todo passo que falha grava também
# este trecho decisivo no próprio registro da branch.
trecho_excecao() {
  local log="$1" rotulo="$2" inicio de
  inicio=$(grep -n -m 1 -E 'rails aborted!|An error occurred|error occurred while|cannot load such file|uninitialized constant|undefined (method|local variable)|Failure/Error' "$log" | cut -d: -f1)
  if [ -z "$inicio" ]; then
    inicio=$(grep -n -m 1 -E '[A-Za-z_:]+(Error|Exception)\b' "$log" | cut -d: -f1)
  fi
  {
    echo
    echo "${rotulo} — trecho decisivo (anúncio da exceção):"
    echo '```'
    if [ -n "$inicio" ]; then
      de=$(( inicio > 3 ? inicio - 2 : 1 ))
      sed -n "${de},$(( inicio + 30 ))p" "$log"
    else
      echo "(nenhum anúncio de exceção localizado; primeiras 40 linhas do log)"
      head -n 40 "$log"
    fi
    echo '```'
  } >> "$RES"
}

# --- 1. Build da stack do app, como commitada --------------------------------
echo "== [1/3] docker compose build (stack do app) =="
docker compose build > prova/logs/app-build.log 2>&1
APP_BUILD_EXIT=$?
echo "- Build da stack do app (\`docker compose build\`): exit $APP_BUILD_EXIT" >> "$RES"
if [ "$APP_BUILD_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/app-build.log "Build do app"
  { echo; echo "Últimas linhas do build do app:"; echo '```'; tail -n 15 prova/logs/app-build.log; echo '```'; } >> "$RES"
fi

# --- 2. Harness: infra do app + serviço prova --------------------------------
echo "== [2/3] harness: up (postgres, redis, prova) =="
$COMPOSE_PROVA up -d --build prova > prova/logs/harness-up.log 2>&1
UP_EXIT=$?
echo "- Subida da harness (compose do app + compose.prova): exit $UP_EXIT" >> "$RES"
if [ "$UP_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/harness-up.log "Subida da harness"
  { echo; echo "Últimas linhas da subida da harness:"; echo '```'; tail -n 25 prova/logs/harness-up.log; echo '```'; } >> "$RES"
  echo >> "$RES"
  echo "**Veredito: NÃO PROVADO — a harness não subiu; boot/HTTP/RSpec não executados.**" >> "$RES"
  exit 0
fi

# --- 3a. Banco de teste -------------------------------------------------------
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails db:prepare' > prova/logs/db-prepare.log 2>&1
DB_EXIT=$?
echo "- \`rails db:prepare\` (RAILS_ENV=test): exit $DB_EXIT" >> "$RES"
if [ "$DB_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/db-prepare.log "db:prepare"
  { echo; echo "Últimas linhas do db:prepare:"; echo '```'; tail -n 15 prova/logs/db-prepare.log; echo '```'; } >> "$RES"
fi

# --- 3a-bis. schema.rb gerado pelo prepare verde (item 16 do lote) ------------
# O db:prepare verde gera db/schema.rb dentro do contêiner do serviço prova.
# Ele é copiado pro checkout e commitado NESTA branch pelo próprio script
# (o passo final do workflow só grava o resultado.md). O push daqui não
# redispara o workflow: db/schema.rb não está nos paths dele (e o commit vai
# com [skip ci] por garantia).
if [ "$DB_EXIT" -eq 0 ]; then
  if $COMPOSE_PROVA cp prova:/app/db/schema.rb db/schema.rb > prova/logs/schema-cp.log 2>&1 && [ -s db/schema.rb ]; then
    echo "- \`db/schema.rb\` gerado pelo db:prepare verde e copiado do contêiner ($(wc -c < db/schema.rb) bytes)." >> "$RES"
    git config user.name "github-actions[bot]"
    git config user.email "github-actions[bot]@users.noreply.github.com"
    git add db/schema.rb
    if git diff --cached --quiet; then
      echo "- \`db/schema.rb\` idêntico ao já versionado nesta branch — nada a commitar." >> "$RES"
    elif git commit -m "prova: db/schema.rb gerado no db:prepare verde (execução ${GITHUB_RUN_ID:-local}) [skip ci]" > prova/logs/schema-commit.log 2>&1 && git push origin HEAD:prova-wine > prova/logs/schema-push.log 2>&1; then
      echo "- \`db/schema.rb\` commitado e enviado à branch prova-wine pela harness." >> "$RES"
    else
      echo "- \`db/schema.rb\` gerado e copiado, mas o commit/push a partir do script falhou — ver artefato de logs (schema-commit.log/schema-push.log)." >> "$RES"
    fi
  else
    echo "- \`db/schema.rb\`: db:prepare verde, mas a cópia do contêiner falhou — ver artefato de logs (schema-cp.log). Item 16 segue pendente." >> "$RES"
  fi
else
  echo "- \`db/schema.rb\`: db:prepare NÃO ficou verde (exit $DB_EXIT) — schema não gerado nesta execução. Item 16 segue pendente." >> "$RES"
fi

# --- 3a-ter. Defesa permanente do H (Run #23): contagens nos dois momentos --
# A Etapa 2 (Run #22) CONFIRMOU por medição o mecanismo do H: o
# db:prepare (passo 3a) semeia o banco de teste com os 50 wines do
# db/seeds.rb (sem guarda de ambiente) e os 4 exemplos de escopo do
# wine_spec contavam a tabela semeada. Correção da Etapa 3 NA CAMADA DA
# HARNESS (os seeds são dado de desenvolvimento por desenho; nenhum
# arquivo do app muda por este mecanismo): o prepare segue rodando como
# prova — verde e com os 50 seeds, a impressão digital do mecanismo — e
# a suíte passa a rodar sobre o banco de teste RECRIADO SÓ DO SCHEMA
# (passo 3a-quater, depois do prepare e da captura do schema). Este
# passo vira defesa permanente: imprime a contagem de wines nos dois
# momentos (pós-prepare = 50; entrada da suíte = 0) e roda os 4 exemplos
# do H isolados contra o banco limpo. O diagnóstico F+G da Etapa 2
# cumpriu o papel — a exceção que o job engolia foi nomeada
# (Encoding::UndefinedConversionError no File.write texto sobre a string
# binária do render do Prawn) e corrigida no app nesta rodada
# (File.binwrite no caminho PDF) — e não roda mais aqui; o script
# prova/diagnostico-etapa2.rb fica na branch como registro da medição.
H_SEED=20261221
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails runner "puts \"ENTRADA_POS_PREPARE_WINES_TOTAL=#{Wine.count}\"; puts \"ENTRADA_POS_PREPARE_PRECO_40_80=#{Wine.by_price_range(40, 80).count}\"; puts \"ENTRADA_POS_PREPARE_UVA_CABERNET_SAUVIGNON=#{Wine.by_grape_type(%q{Cabernet Sauvignon}).count}\"; puts \"ENTRADA_POS_PREPARE_SEARCH_CHATEAU=#{Wine.search(%q{Château}).count}\"; puts \"ENTRADA_POS_PREPARE_SEARCH_BORDEAUX=#{Wine.search(%q{Bordeaux}).count}\""' > prova/logs/defesa-h-pos-prepare.log 2>&1
H_PRE_EXIT=$?
echo "- Defesa H (Run #23) — contagem pós-\`db:prepare\` (momento 1, com os seeds do prepare): exit $H_PRE_EXIT" >> "$RES"
{ echo; echo "Contagem pós-prepare (momento 1 — a impressão digital do mecanismo: 50 wines dos seeds):"; echo '```'; cat prova/logs/defesa-h-pos-prepare.log; echo '```'; } >> "$RES"
if [ "$H_PRE_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/defesa-h-pos-prepare.log "Defesa H (contagem pós-prepare)"
fi

# --- 3a-quater. Banco de teste recriado só do schema (correção do H) ---------
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails db:drop db:create db:schema:load' > prova/logs/db-recria-schema.log 2>&1
RECRIA_EXIT=$?
echo "- Banco de teste recriado só do schema (\`db:drop db:create db:schema:load\`, depois do prepare e da captura do schema): exit $RECRIA_EXIT" >> "$RES"
if [ "$RECRIA_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/db-recria-schema.log "Recriação do banco só do schema"
  { echo; echo "Últimas linhas da recriação do banco:"; echo '```'; tail -n 15 prova/logs/db-recria-schema.log; echo '```'; } >> "$RES"
fi

$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails runner "puts \"ENTRADA_SUITE_WINES_TOTAL=#{Wine.count}\"; puts \"ENTRADA_SUITE_PRECO_40_80=#{Wine.by_price_range(40, 80).count}\"; puts \"ENTRADA_SUITE_UVA_CABERNET_SAUVIGNON=#{Wine.by_grape_type(%q{Cabernet Sauvignon}).count}\"; puts \"ENTRADA_SUITE_SEARCH_CHATEAU=#{Wine.search(%q{Château}).count}\"; puts \"ENTRADA_SUITE_SEARCH_BORDEAUX=#{Wine.search(%q{Bordeaux}).count}\""' > prova/logs/defesa-h-entrada-suite.log 2>&1
H_COUNT_EXIT=$?
echo "- Defesa H (Run #23) — contagem de entrada da suíte (momento 2, banco só do schema): exit $H_COUNT_EXIT (seed do RSpec dos isolados: $H_SEED)" >> "$RES"
{ echo; echo "Contagem de entrada da suíte (momento 2 — esperado: 0 em tudo):"; echo '```'; cat prova/logs/defesa-h-entrada-suite.log; echo '```'; } >> "$RES"
if [ "$H_COUNT_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/defesa-h-entrada-suite.log "Defesa H (contagem de entrada da suíte)"
fi

$COMPOSE_PROVA exec -T prova bash -c "bundle exec rspec spec/models/wine_spec.rb:21 spec/models/wine_spec.rb:34 spec/models/wine_spec.rb:61 spec/models/wine_spec.rb:67 --seed $H_SEED --format documentation" > prova/logs/defesa-h-isolados.log 2>&1
H_ISO_EXIT=$?
H_ISO_SUMMARY=$(grep -E '^[0-9]+ examples?, ' prova/logs/defesa-h-isolados.log | tail -1)
H_ISO_SUMMARY=${H_ISO_SUMMARY:-resumo não encontrado no log}
echo "- Defesa H (Run #23) — 4 exemplos isolados contra o banco limpo (spec/models/wine_spec.rb:21/:34/:61/:67, --seed $H_SEED): exit $H_ISO_EXIT — $H_ISO_SUMMARY" >> "$RES"
{
  echo
  echo "Falhas/resumo dos 4 exemplos isolados do H (banco limpo):"
  echo '```'
  if grep -q '^Failures:' prova/logs/defesa-h-isolados.log; then
    sed -n '/^Failures:/,$p' prova/logs/defesa-h-isolados.log
  else
    tail -n 30 prova/logs/defesa-h-isolados.log
  fi
  echo '```'
} >> "$RES"

# --- 3a-quinquies. Diagnóstico D1 (Run #24): conferência do estado do job ---
# Conferência instrumentada do item D1 do plano aprovado, ANTES de
# qualquer correção: o script prova/diagnostico-d1.rb monta o cenário
# do exemplo generate_report_job_spec.rb:23 (report pelo factory, que
# hoje nasce 'completed'), roda o GenerateReportJob de verdade em
# transação revertida e imprime status pós-perform, subject do e-mail
# e delta de deliveries. Previsão registrada no plano: status
# 'completed' + subject "Your Wine Report is Ready for Download!" +
# delta 1. Se desmentir, o item muda de camada e volta pra decisão.
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails runner prova/diagnostico-d1.rb' > prova/logs/diagnostico-d1.log 2>&1
D1_EXIT=$?
echo "- Diagnóstico D1 (Run #24) — conferência instrumentada do estado do GenerateReportJob: exit $D1_EXIT" >> "$RES"
{
  echo
  echo "Diagnóstico D1 — linhas D1_ (cenário, status pós-perform, subject, deliveries):"
  echo '```'
  if grep -q '^D1_' prova/logs/diagnostico-d1.log; then
    grep '^D1_' prova/logs/diagnostico-d1.log
  else
    cat prova/logs/diagnostico-d1.log
  fi
  echo '```'
} >> "$RES"
if [ "$D1_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/diagnostico-d1.log "Diagnóstico D1"
fi

# --- 3b. Boot + HTTP ----------------------------------------------------------
$COMPOSE_PROVA exec -T prova bash -c '
  mkdir -p tmp/pids && rm -f tmp/pids/server.pid
  (bundle exec rails server -p 3000 -b 0.0.0.0 -P tmp/pids/server.pid > /tmp/puma.log 2>&1 &)
  code=000
  for i in $(seq 1 40); do
    # Correção da Run #1: o "-w" já imprime 000 quando a conexão falha; o
    # antigo "|| echo 000" somava outro 000, gerava "000000" e o laço quebrava
    # na 1ª tentativa, sem dar a janela de 80 s ao servidor. Com "|| true" e o
    # default abaixo, code fica "000" e o laço espera de verdade.
    code=$(curl -s -o /tmp/health.body -w "%{http_code}" http://localhost:3000/health || true)
    code=${code:-000}
    [ "$code" != "000" ] && break
    sleep 2
  done
  echo "HTTP_STATUS=$code"
  echo "--- corpo da resposta /health ---"
  head -c 400 /tmp/health.body 2>/dev/null; echo
  echo "--- puma: primeiras 40 linhas (anúncio de exceção, se houver) ---"
  head -n 40 /tmp/puma.log
  echo "--- puma: últimas 20 linhas ---"
  tail -n 20 /tmp/puma.log
  # D4 (Run #24): o servidor do 3b é encerrado PELO PIDFILE — o antigo
  # pkill -f "rails server" não casava o título do processo Puma
  # ("puma … [WineRecommender]") e o servidor ficava de pé, colidindo
  # com o smoke do 3d (a colisão medida na Run #23).
  if [ -f tmp/pids/server.pid ]; then
    kill "$(cat tmp/pids/server.pid)" 2>/dev/null || true
    sleep 2
    echo "SERVIDOR_3B_ENCERRADO_PELO_PIDFILE=sim"
  else
    echo "SERVIDOR_3B_ENCERRADO_PELO_PIDFILE=pidfile-ausente"
  fi
' > prova/logs/http.log 2>&1
HTTP_STATUS=$(grep -o 'HTTP_STATUS=[0-9]*' prova/logs/http.log | tail -1 | cut -d= -f2)
HTTP_STATUS=${HTTP_STATUS:-sem-resposta}
echo "- Boot do servidor + GET /health: HTTP $HTTP_STATUS" >> "$RES"
{ echo; echo "Log do boot/HTTP:"; echo '```'; cat prova/logs/http.log; echo '```'; } >> "$RES"

# --- 3c. RSpec ----------------------------------------------------------------
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rspec --format progress' > prova/logs/rspec.log 2>&1
RSPEC_EXIT=$?
RSPEC_SUMMARY=$(grep -E '^[0-9]+ examples?, ' prova/logs/rspec.log | tail -1)
RSPEC_SUMMARY=${RSPEC_SUMMARY:-resumo não encontrado no log}
echo "- RSpec (spec/): exit $RSPEC_EXIT — $RSPEC_SUMMARY" >> "$RES"
if [ "$RSPEC_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/rspec.log "RSpec"
fi
{ echo; echo "Últimas linhas do RSpec:"; echo '```'; tail -n 30 prova/logs/rspec.log; echo '```'; } >> "$RES"

# --- 3c-bis. Mapa completo das falhas do RSpec em JSON (Run #16) -------------
# Segunda execução do RSpec, idêntica à do passo 3c exceto pelo formato: o
# --format json --out grava um objeto por exemplo (arquivo, descrição
# completa, status e, nas falhas, exception.class/message/backtrace) em
# /tmp/rspec-falhas.json dentro do contêiner. É inventário puro — nenhuma
# correção é aplicada nesta run. O arquivo é copiado pro checkout e
# commitado NESTA branch pelo próprio script (mesmo mecanismo do schema.rb,
# passo 3a-bis): o passo final do workflow só grava o resultado.md, e o
# artefato de logs do Actions não é baixável pelo conector.
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rspec --format progress --format json --out /tmp/rspec-falhas.json' > prova/logs/rspec-json.log 2>&1
RSPEC_JSON_EXIT=$?
RSPEC_JSON_SUMMARY=$(grep -E '^[0-9]+ examples?, ' prova/logs/rspec-json.log | tail -1)
RSPEC_JSON_SUMMARY=${RSPEC_JSON_SUMMARY:-resumo não encontrado no log da execução JSON}
if $COMPOSE_PROVA cp prova:/tmp/rspec-falhas.json prova/rspec-falhas.json > prova/logs/rspec-json-cp.log 2>&1 && [ -s prova/rspec-falhas.json ]; then
  echo "- Mapa de falhas do RSpec (execução JSON, inventário da Run #16): exit $RSPEC_JSON_EXIT — $RSPEC_JSON_SUMMARY — \`prova/rspec-falhas.json\` gravado ($(wc -c < prova/rspec-falhas.json) bytes)." >> "$RES"
  git config user.name "github-actions[bot]"
  git config user.email "github-actions[bot]@users.noreply.github.com"
  git add prova/rspec-falhas.json
  if git diff --cached --quiet; then
    echo "- \`prova/rspec-falhas.json\` idêntico ao já versionado nesta branch — nada a commitar." >> "$RES"
  elif git commit -m "prova: mapa completo das falhas do RSpec em JSON (execução ${GITHUB_RUN_ID:-local}) [skip ci]" > prova/logs/rspec-json-commit.log 2>&1 && git push origin HEAD:prova-wine > prova/logs/rspec-json-push.log 2>&1; then
    echo "- \`prova/rspec-falhas.json\` commitado e enviado à branch prova-wine pela harness." >> "$RES"
  else
    echo "- \`prova/rspec-falhas.json\` gerado e copiado, mas o commit/push a partir do script falhou — ver artefato de logs (rspec-json-commit.log/rspec-json-push.log)." >> "$RES"
  fi
else
  echo "- Mapa de falhas do RSpec: a geração/cópia do JSON falhou (execução JSON exit $RSPEC_JSON_EXIT) — ver artefato de logs (rspec-json.log/rspec-json-cp.log)." >> "$RES"
fi

# --- 3c-ter. Protocolo de reexecuções contadas do D3 (Run #24) ---------------
# O mailer_spec:22 é intermitente por mecanismo medido (Faker sem
# semente × escaping HTML do nome): pela regra dele, um vermelho
# sozinho não condena e um verde sozinho não prova — o veredito sobre
# o exemplo anda com REEXECUÇÕES CONTADAS. Nesta run (Fase 1, sem a
# correção do D3), as 3 execuções são a LINHA DE BASE da intermitência:
# cada uma grava o seu placar no resultado, sem veredito. Na Run #25
# (com a correção), o mesmo passo acompanha o veredito do item.
for n in 1 2 3; do
  $COMPOSE_PROVA exec -T prova bash -c 'bundle exec rspec spec/mailers/recommendation_mailer_spec.rb:22 --format progress' > "prova/logs/mailer-reexec-$n.log" 2>&1
  REX_EXIT=$?
  REX_SUMMARY=$(grep -E '^[0-9]+ examples?, ' "prova/logs/mailer-reexec-$n.log" | tail -1)
  REX_SUMMARY=${REX_SUMMARY:-resumo não encontrado no log}
  echo "- Protocolo D3 (Run #24) — reexecução $n de 3 de spec/mailers/recommendation_mailer_spec.rb:22: exit $REX_EXIT — $REX_SUMMARY" >> "$RES"
done

# --- 3d. Smoke dos fluxos principais (Etapa 6 — fechamento, Run #23) --------
# Um request por fluxo principal contra o app de prova, DEPOIS da suíte
# (os dados de smoke nascem aqui e não contaminam nenhum exemplo): um
# usuário e um wine criados por rails runner, o servidor sobe de novo e
# cada fluxo grava o seu status HTTP no resultado — sem sessão (/up,
# /health e a página de login) e com sessão Devise (raiz, index de
# wines, show do wine). O /up entra como medido: este app NÃO define a
# rota /up em config/routes.rb (a saúde dele é o /health do passo 3b) —
# o status dele fica registrado como vier, sem correção fora do lote.
# Run #24 (D4 do plano aprovado): o smoke é ISOLADO — servidor próprio
# com pidfile próprio (tmp/pids/smoke.pid) e porta própria (3001),
# encerrado pelo pidfile; o 3b também passou a morrer pelo pidfile
# dele. Some a colisão da Run #23 ("A server is already running
# (pid: 107)", exit 143) e os status passam a ser medidos contra o
# servidor do próprio smoke. O passo também grava a PRIMEIRA exceção
# anunciada no log do Puma do smoke (a nomeação dos 500s do D4) e três
# sondas dos colaterais aprovados: SMOKE_WINE_ROUTES (colateral 7,
# scope recent), SMOKE_RECOMMENDATIONS (colateral 8, average nil) e
# SMOKE_TURBO_SIGN_OUT (colateral 6, data-turbo-method="delete" no
# corpo da raiz com sessão).
$COMPOSE_PROVA exec -T prova bash -c 'bundle exec rails runner "u = User.create!(name: %q{Smoke Prova}, email: %q{smoke@prova.local}, password: %q{smoke-pass-123}, password_confirmation: %q{smoke-pass-123}); w = Wine.create!(name: %q{Vinho Smoke Prova}, price: 42, rating: 4, grape_type: %q{Merlot}, region: %q{Bordeaux}); puts \"SMOKE_USER_ID=#{u.id}\"; puts \"SMOKE_WINE_ID=#{w.id}\""' > prova/logs/smoke-dados.log 2>&1
SMOKE_DADOS_EXIT=$?
echo "- Smoke (Etapa 6) — criação do usuário/wine de smoke: exit $SMOKE_DADOS_EXIT" >> "$RES"
{ echo; echo "Criação dos dados do smoke:"; echo '```'; cat prova/logs/smoke-dados.log; echo '```'; } >> "$RES"
if [ "$SMOKE_DADOS_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/smoke-dados.log "Smoke (criação dos dados)"
fi

$COMPOSE_PROVA exec -T prova bash -c '
  mkdir -p tmp/pids && rm -f tmp/pids/smoke.pid
  (bundle exec rails server -p 3001 -b 0.0.0.0 -P tmp/pids/smoke.pid > /tmp/puma-smoke.log 2>&1 &)
  code=000
  for i in $(seq 1 40); do
    code=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3001/health || true)
    code=${code:-000}
    [ "$code" != "000" ] && break
    sleep 2
  done
  echo "SMOKE_BOOT_PROPRIO_HEALTH=$code"
  JAR=/tmp/smoke-cookies.txt
  rm -f $JAR
  echo "SMOKE_UP=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3001/up || true)"
  echo "SMOKE_HEALTH=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3001/health || true)"
  echo "SMOKE_RAIZ_SEM_SESSAO=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3001/ || true)"
  echo "SMOKE_LOGIN_PAGINA=$(curl -s -o /tmp/smoke-login.html -w "%{http_code}" -c $JAR http://localhost:3001/users/sign_in || true)"
  TOKEN=$(grep -o "authenticity_token\" value=\"[^\"]*\"" /tmp/smoke-login.html | head -1 | cut -d "\"" -f 3)
  echo "SMOKE_LOGIN_POST=$(curl -s -o /dev/null -w "%{http_code}" -b $JAR -c $JAR -X POST http://localhost:3001/users/sign_in --data-urlencode "authenticity_token=$TOKEN" --data-urlencode "user[email]=smoke@prova.local" --data-urlencode "user[password]=smoke-pass-123" || true)"
  WID=$(bundle exec rails runner "puts Wine.order(:id).last&.id" 2>/dev/null | tail -1)
  echo "SMOKE_RAIZ=$(curl -s -o /tmp/smoke-raiz.html -w "%{http_code}" -b $JAR http://localhost:3001/ || true)"
  echo "SMOKE_WINES_INDEX=$(curl -s -o /dev/null -w "%{http_code}" -b $JAR http://localhost:3001/wines || true)"
  if [ -n "$WID" ]; then
    echo "SMOKE_WINE_SHOW=$(curl -s -o /dev/null -w "%{http_code}" -b $JAR http://localhost:3001/wines/$WID || true)"
  else
    echo "SMOKE_WINE_SHOW=SEM_WINE"
  fi
  echo "SMOKE_WINE_ROUTES=$(curl -s -o /dev/null -w "%{http_code}" -b $JAR http://localhost:3001/wine_routes || true)"
  echo "SMOKE_RECOMMENDATIONS=$(curl -s -o /dev/null -w "%{http_code}" -b $JAR http://localhost:3001/recommendations || true)"
  if grep -q "data-turbo-method=\"delete\"" /tmp/smoke-raiz.html 2>/dev/null; then
    echo "SMOKE_TURBO_SIGN_OUT=presente"
  else
    echo "SMOKE_TURBO_SIGN_OUT=ausente"
  fi
  echo "--- puma do smoke: primeira exceção anunciada (nomeação dos 500s, D4) ---"
  INI=$(grep -n -m 1 -E "Completed 500|[A-Za-z_:]+(Error|Exception)\b" /tmp/puma-smoke.log | cut -d: -f1)
  if [ -n "$INI" ]; then
    DE=$(( INI > 4 ? INI - 4 : 1 ))
    sed -n "${DE},$(( INI + 30 ))p" /tmp/puma-smoke.log
  else
    echo "(nenhuma exceção localizada no log do smoke)"
  fi
  echo "--- puma do smoke: últimas 15 linhas ---"
  tail -n 15 /tmp/puma-smoke.log
  if [ -f tmp/pids/smoke.pid ]; then
    kill "$(cat tmp/pids/smoke.pid)" 2>/dev/null || true
    sleep 2
    echo "SERVIDOR_SMOKE_ENCERRADO_PELO_PIDFILE=sim"
  else
    echo "SERVIDOR_SMOKE_ENCERRADO_PELO_PIDFILE=pidfile-ausente"
  fi
' > prova/logs/smoke.log 2>&1
SMOKE_EXIT=$?
echo "- Smoke (Etapa 6) — fluxos principais contra o app de prova: exit $SMOKE_EXIT (status por fluxo no log abaixo)" >> "$RES"
{ echo; echo "Smoke — status por fluxo:"; echo '```'; cat prova/logs/smoke.log; echo '```'; } >> "$RES"

# --- 3e. Smoke de PRODUÇÃO (Run #29 — defesa permanente) ---------------------
# A prova histórica rodava SÓ em RAILS_ENV=test, e o defeito que derrubou o
# deploy da demo no Render (dep-dclk5tgae00c73a82u40) morava no load do
# environment de PRODUÇÃO (production.rb → config.action_mailer →
# on_load(:action_mailer) antes do add_delivery_method) — em test o
# production.rb nem é lido. Este passo carrega o environment de produção
# de verdade, nas condições do Render (RESEND_API_KEY presente,
# SECRET_KEY_BASE), com valores DUMMY gerados na hora
# (nenhum segredo real entra aqui): db:prepare num banco descartável da
# harness (o passo exato que morreu no Render: db:prepare →
# db:load_config → environment) + um runner que confere a fiação do
# mailer em produção (método :resend selecionado, classe ResendDelivery
# registrada, chave lida do ENV pela própria classe). Limite nomeado:
# o passo NÃO sobe o Puma de produção — assets/serving são da imagem
# do app (Dockerfile do repo, build do passo 1 e deploy do Render); o
# que ele cobre é a classe do defeito medido, o load do environment.
# Run #30: a conexão do passo usa a configuração discreta DB_* do
# serviço prova (sem DATABASE_URL) — medido na Run #29 que a URL
# montada pelo passo falhou a autenticação no postgres da harness
# depois de o environment já ter carregado, enquanto a discreta
# autenticou na mesma execução (mecanismo da divergência não
# isolado; o load do environment não depende da fonte da conexão).
$COMPOSE_PROVA exec -T prova bash -c '
  export RAILS_ENV=production
  export RESEND_API_KEY=re_dummy_smoke_producao
  export SECRET_KEY_BASE=$(ruby -e "require \"securerandom\"; print SecureRandom.hex(64)")
  bundle exec rails db:prepare
' > prova/logs/prod-smoke-prepare.log 2>&1
PROD_PREPARE_EXIT=$?
echo "- Smoke de produção (Run #29) — \`rails db:prepare\` com RAILS_ENV=production (banco descartável da harness, valores dummy): exit $PROD_PREPARE_EXIT" >> "$RES"
if [ "$PROD_PREPARE_EXIT" -ne 0 ]; then
  trecho_excecao prova/logs/prod-smoke-prepare.log "Smoke de produção (db:prepare)"
  { echo; echo "Últimas linhas do smoke de produção (db:prepare):"; echo '```'; tail -n 15 prova/logs/prod-smoke-prepare.log; echo '```'; } >> "$RES"
fi

PROD_RUNNER_EXIT=nao-executado
if [ "$PROD_PREPARE_EXIT" -eq 0 ]; then
  $COMPOSE_PROVA exec -T prova bash -c '
    export RAILS_ENV=production
    export RESEND_API_KEY=re_dummy_smoke_producao
    export SECRET_KEY_BASE=$(ruby -e "require \"securerandom\"; print SecureRandom.hex(64)")
    bundle exec rails runner "
      puts \"PROD_DB_DATABASE=#{ActiveRecord::Base.connection_db_config.database}\"
      puts \"PROD_DELIVERY_METHOD=#{ActionMailer::Base.delivery_method}\"
      puts \"PROD_DELIVERY_CLASS=#{ActionMailer::Base.delivery_methods[:resend]}\"
      entrega = ResendDelivery.new(ActionMailer::Base.resend_settings)
      puts \"PROD_DELIVERY_API_KEY_DO_ENV=#{entrega.instance_variable_get(:@api_key) == ENV[\"RESEND_API_KEY\"]}\"
    "
  ' > prova/logs/prod-smoke-runner.log 2>&1
  PROD_RUNNER_EXIT=$?
fi
echo "- Smoke de produção (Run #29) — runner de conferência do mailer (RAILS_ENV=production): exit $PROD_RUNNER_EXIT" >> "$RES"
{
  echo
  echo "Smoke de produção — saída do runner (linhas PROD_):"
  echo '```'
  if [ -f prova/logs/prod-smoke-runner.log ] && grep -q '^PROD_' prova/logs/prod-smoke-runner.log; then
    grep '^PROD_' prova/logs/prod-smoke-runner.log
  elif [ -f prova/logs/prod-smoke-runner.log ]; then
    cat prova/logs/prod-smoke-runner.log
  else
    echo "(runner não executado — o db:prepare de produção falhou antes)"
  fi
  echo '```'
} >> "$RES"
if [ "$PROD_RUNNER_EXIT" != "0" ] && [ "$PROD_RUNNER_EXIT" != "nao-executado" ]; then
  trecho_excecao prova/logs/prod-smoke-runner.log "Smoke de produção (runner)"
fi

PROD_SMOKE_OK=nao
if [ "$PROD_PREPARE_EXIT" -eq 0 ] && [ "$PROD_RUNNER_EXIT" = "0" ] \
  && grep -q '^PROD_DELIVERY_METHOD=resend$' prova/logs/prod-smoke-runner.log \
  && grep -q '^PROD_DELIVERY_CLASS=ResendDelivery$' prova/logs/prod-smoke-runner.log \
  && grep -q '^PROD_DELIVERY_API_KEY_DO_ENV=true$' prova/logs/prod-smoke-runner.log; then
  PROD_SMOKE_OK=sim
fi
echo "- Smoke de produção (Run #29) — veredito do passo: $PROD_SMOKE_OK (exige prepare exit 0 + runner exit 0 + PROD_DELIVERY_METHOD=resend + PROD_DELIVERY_CLASS=ResendDelivery + PROD_DELIVERY_API_KEY_DO_ENV=true)" >> "$RES"

# --- 3f. Partida REAL da demo (Run #31 — defesa permanente) -------------------
# O passo 3e carrega o environment de produção, mas tinha o limite nomeado
# de NÃO subir o Puma pelo caminho real de partida — e o terceiro defeito
# da demo morava exatamente aí: o deploy dep-dclkfcbncjis73b3rtbg (Render,
# sobre a master 2bb93877) atravessou prepare, seed da demo e relatório, o
# Puma iniciou ouvindo na porta e caiu ao gravar o pidfile
# tmp/pids/demo-server.pid, porque a imagem não traz tmp/pids e o Puma
# chamado direto pelo config/puma.demo.rb não cria o diretório.
# Este passo executa o MESMO comando que o Render usa (o dockerCommand do
# render.yaml: `bash bin/demo-start.sh`), nas condições de produção do
# passo 3e (configuração discreta DB_* do serviço prova, SECRET_KEY_BASE e
# RESEND_API_KEY dummy gerados na hora — nenhum segredo real —, PORT
# própria 3002), com um preparo decisivo: `rm -rf tmp/pids` antes de subir.
# Sem o rm, o passo mediria o `mkdir -p tmp/pids` que o passo 3d faz pro
# smoke dele, não a partida real. A sonda espera o /health responder 200
# (ou o processo cair, com o trecho do log gravado no resultado), confere
# o pidfile GRAVADO (tmp/pids/demo-server.pid — a asserção da regressão) e
# derruba tudo no fim. Dois cuidados medidos na Run #31: (a) a sonda
# envia X-Forwarded-Proto: https — o production.rb liga force_ssl e, sem
# o cabeçalho, o app responde 308 ao http puro do contêiner; no Render a
# borda termina o TLS e é exatamente esse cabeçalho que ela entrega, ou
# seja, a sonda mede a requisição como o visitante a faz; (b) a partida
# sobe com setsid (grupo de processos próprio) e a derrubada é por GRUPO
# — a primeira versão do passo varria o /proc por "sidekiq" e matava o
# próprio shell do exec (o cmdline dele contém o texto do passo inteiro),
# fechando o passo com exit 143 antes de gravar o encerramento.
# Limite nomeado: o passo roda na imagem da harness (Dockerfile.prova),
# não na imagem do app do Render — o build da imagem do app é o passo 1
# deste script e o deploy em si é do Render; o que o 3f cobre é a classe
# do defeito: o script de partida executado de ponta a ponta, com o
# tmp/pids ausente, até servir HTTP de verdade.
# Run #33: o passo passa a rodar com o ambiente EQUIVALENTE AO DO RENDER
# (RAILS_LOG_TO_STDOUT=true do Dockerfile do app — o delta que escondia
# o defeito nº 17 —, MAILER_PROTOCOL/MALLOC_ARENA_MAX do render.yaml,
# RENDER/RENDER_EXTERNAL_HOSTNAME injetadas pelo Render, sondas com o
# Host público) e ganha a sonda DIRETA (HTTP puro na porta, sem
# X-Forwarded-Proto, como o health check interno do Render), além da
# sonda com o cabeçalho. O veredito do passo passa a exigir também
# DEMO_START_ERRO_TAGGED=nao e DEMO_START_HEALTH_DIRETO em {200, 308}.
# Mecanismo, prova dirigida e previsão no cabeçalho da Run #33, no topo
# deste arquivo.
# Runs #35/#36: o passo ganha as asserções dos itens A (L1) e B (L3) —
# tempo até a porta abrir, porta antes do setup, worker vivo no Redis
# (Sidekiq::ProcessSet), job enfileirado→executado de ponta a ponta,
# RSS dos dois processos contra o teto de 512 MB (medição, não portão),
# status do setup pós-boot e o teste de supervisão (derrubar o worker
# tem de derrubar o serviço inteiro). O veredito passa a exigi-las.
# Diagnóstico, desenho e previsões nos cabeçalhos das Runs #35/#36, no
# topo deste arquivo.
# Runner da conferência da fila (Runs #35/#36): gravado no contêiner
# antes da partida. Ele espera a conta demo existir (no desenho novo o
# setup é pós-boot e paralelo à porta), lê quantos processos Sidekiq
# estão registrados no Redis (Sidekiq::ProcessSet — o heartbeat do
# worker) e enfileira um GenerateReportJob de verdade, esperando o
# relatório concluir. As linhas JOB_* são a medição; o passo deriva
# delas DEMO_START_SIDEKIQ_VIVO e DEMO_START_JOB_FILA.
$COMPOSE_PROVA exec -T prova sh -c "cat > /tmp/job_fila.rb" <<'JOBEOF'
require "sidekiq/api"
limite_conta = Time.now + 150
demo = nil
while Time.now < limite_conta
  demo = User.find_by(email: "demo@winerecommender.app")
  break if demo
  sleep 3
end
if demo.nil?
  puts "JOB_FILA=sem-conta-demo"
else
  processos = begin
    Sidekiq::ProcessSet.new.size
  rescue => e
    puts "JOB_PROCESSSET_ERRO=#{e.class}"
    -1
  end
  puts "JOB_SIDEKIQ_PROCESSOS=#{processos}"
  relatorio = demo.reports.create!(report_type: "pdf")
  GenerateReportJob.perform_async(relatorio.id)
  puts "JOB_ENFILEIRADO_ID=#{relatorio.id}"
  limite_job = Time.now + 120
  status = relatorio.status
  while Time.now < limite_job
    status = relatorio.reload.status
    break if %w[completed failed].include?(status.to_s)
    sleep 3
  end
  puts "JOB_STATUS_FINAL=#{status}"
  puts(status.to_s == "completed" ? "JOB_FILA=executado" : "JOB_FILA=nao-executou")
end
JOBEOF
$COMPOSE_PROVA exec -T prova sh -c "cat > /tmp/espera_worker.rb" <<'ESPERAEOF'
require "sidekiq/api"
limite = Time.now + 120
pronto = false
while Time.now < limite
  begin
    if Sidekiq::ProcessSet.new.size >= 1
      pronto = true
      break
    end
  rescue => e
    puts "ESPERA_WORKER_ERRO=#{e.class}"
    break
  end
  sleep 3
end
puts(pronto ? "ESPERA_WORKER=pronto" : "ESPERA_WORKER=nao")
ESPERAEOF
$COMPOSE_PROVA exec -T prova bash -c '
  export RAILS_ENV=production
  export RESEND_API_KEY=re_dummy_partida_demo
  export SECRET_KEY_BASE=$(ruby -e "require \"securerandom\"; print SecureRandom.hex(64)")
  export RAILS_SERVE_STATIC_FILES=1
  export MAILER_FROM=onboarding@resend.dev
  export MAILER_PROTOCOL=https
  export PORT=3002
  # Ambiente equivalente ao do Render (Run #33): RAILS_LOG_TO_STDOUT=true
  # vem do ENV da imagem final do Dockerfile do app (o delta do defeito
  # nº 17); MAILER_PROTOCOL=https e MALLOC_ARENA_MAX=2, do render.yaml;
  # RENDER=true e RENDER_EXTERNAL_HOSTNAME, injetadas pelo Render (a
  # PORT injetada é 10000 — a do passo segue 3002, própria; o número
  # não é o mecanismo). As sondas enviam o Host público, que é o que a
  # borda do Render entrega ao contêiner.
  export RAILS_LOG_TO_STDOUT=true
  export RENDER=true
  export RENDER_EXTERNAL_HOSTNAME=wine-recommender-h3bi.onrender.com
  export MALLOC_ARENA_MAX=2
  HOST_DEMO=wine-recommender-h3bi.onrender.com
  rm -rf tmp/pids
  rm -f tmp/demo-setup-status.txt
  T0=$(date +%s)
  setsid bash bin/demo-start.sh > /tmp/demo-start.log 2>&1 &
  START_PID=$!
  code=000
  tentativas=0
  for i in $(seq 1 120); do
    tentativas=$i
    if ! kill -0 "$START_PID" 2>/dev/null; then
      break
    fi
    code=$(curl -s -o /dev/null -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" http://localhost:3002/health || true)
    code=${code:-000}
    [ "$code" = "200" ] && break
    # Defeito nº 17: com a assinatura do erro já no log, a sonda nunca
    # vai ver 200 — encerra a espera cedo e mede o resto do passo.
    if grep -q "undefined method .tagged. for an instance of Logger::Formatter" /tmp/demo-start.log 2>/dev/null; then
      break
    fi
    sleep 2
  done
  echo "DEMO_START_HEALTH=$code"
  echo "DEMO_START_TENTATIVAS=$tentativas"
  # Tempo até a porta abrir (Runs #35/#36 — a medida da L3): do
  # lançamento do demo-start ao primeiro /health 200.
  if [ "$code" = "200" ]; then
    echo "DEMO_START_TEMPO_PORTA_S=$(( $(date +%s) - T0 ))"
  else
    echo "DEMO_START_TEMPO_PORTA_S=sem-200"
  fi
  # A porta abriu ANTES de o setup pós-boot concluir? (Item B: no
  # desenho serializado antigo, o arquivo de status nem existe e a
  # porta só abria depois de todo o setup — "nao" honesto.)
  if [ -f tmp/demo-setup-status.txt ] && grep -q "^rodando" tmp/demo-setup-status.txt; then
    echo "DEMO_START_PORTA_ANTES_DO_SETUP=sim"
  else
    echo "DEMO_START_PORTA_ANTES_DO_SETUP=nao"
  fi
  if grep -q "undefined method .tagged. for an instance of Logger::Formatter" /tmp/demo-start.log 2>/dev/null; then
    echo "DEMO_START_ERRO_TAGGED=sim"
  else
    echo "DEMO_START_ERRO_TAGGED=nao"
  fi
  # Sonda DIRETA (Run #33): HTTP puro na porta, SEM X-Forwarded-Proto —
  # o jeito que o health check interno do Render bate. Saudável = o app
  # respondendo (200, ou 308 do force_ssl pro https); 500 com
  # DEMO_START_ERRO_TAGGED=sim é a assinatura do defeito nº 17.
  if kill -0 "$START_PID" 2>/dev/null; then
    direto=$(curl -s -o /dev/null -w "%{http_code}" -H "Host: $HOST_DEMO" http://localhost:3002/health || true)
    direto=${direto:-000}
  else
    direto=processo-morto
  fi
  echo "DEMO_START_HEALTH_DIRETO=$direto"
  if [ -f tmp/pids/demo-server.pid ]; then
    echo "DEMO_START_PIDFILE=presente"
  else
    echo "DEMO_START_PIDFILE=ausente"
  fi
  # Prontidão (Run #38): a varredura de títulos e o runner da fila só
  # medem o worker DEPOIS de ele ser observável. Na Run #37 a porta
  # abriu em 2 s e a varredura rodou ANTES de o Sidekiq terminar o
  # boot (o log da própria run: o /health respondendo às 06:37:11 e
  # o "Booted Rails" do worker às 06:37:12) — título ainda não
  # reescrito, RSS 0, e o runner da fila sem achar a conta demo que
  # o setup criaria segundos depois: a frente mediu a CORRIDA, não o
  # serviço. A espera usa as duas provas que o desenho já produz: o
  # arquivo de status do setup pós-boot fora de "rodando" (a conta
  # demo existe por construção quando ele fecha) e o ProcessSet do
  # Redis com pelo menos 1 worker registrado.
  setup_pre=sem-arquivo
  for i in $(seq 1 60); do
    if [ -f tmp/demo-setup-status.txt ]; then
      setup_pre=$(cat tmp/demo-setup-status.txt)
      [ "$setup_pre" != "rodando" ] && break
    fi
    sleep 2
  done
  echo "DEMO_START_SETUP_PRE=$setup_pre"
  saida_espera=$(bundle exec rails runner /tmp/espera_worker.rb 2>&1)
  echo "$saida_espera" | grep -E "^ESPERA_WORKER" || true
  if echo "$saida_espera" | grep -q "^ESPERA_WORKER=pronto$"; then
    echo "DEMO_START_WORKER_PRONTO=sim"
  else
    echo "DEMO_START_WORKER_PRONTO=nao"
  fi
  # RSS dos dois processos (Runs #35/#36 — a nota de memória da L1):
  # varre o /proc classificando pelo TÍTULO do processo (o Puma e o
  # Sidekiq reescrevem o próprio cmdline pra "puma ..."/"sidekiq ..."),
  # que o cmdline do shell deste exec — "bash -c ..." — não casa (a
  # lição da Run #31). Medição contra o teto de 512 MB do Free,
  # nomeado ao lado; NÃO é portão do veredito.
  rss_puma=0
  rss_sidekiq=0
  sidekiq_pid_vivo=
  for d in /proc/[0-9]*; do
    pid=${d#/proc/}
    [ -r "$d/cmdline" ] || continue
    titulo=$(tr "\0" " " < "$d/cmdline" 2>/dev/null)
    rss=$(awk "/^VmRSS:/ {print \$2}" "$d/status" 2>/dev/null)
    [ -n "$rss" ] || continue
    case "$titulo" in
      "puma "*) rss_puma=$(( rss_puma + rss )) ;;
      "sidekiq "*) rss_sidekiq=$(( rss_sidekiq + rss )); [ -z "$sidekiq_pid_vivo" ] && sidekiq_pid_vivo=$pid ;;
    esac
  done
  echo "DEMO_START_RSS_PUMA_KB=$rss_puma"
  echo "DEMO_START_RSS_SIDEKIQ_KB=$rss_sidekiq"
  echo "DEMO_START_RSS_TOTAL_KB=$(( rss_puma + rss_sidekiq ))"
  echo "DEMO_START_RSS_LIMITE_512MB_KB=524288"
  if kill -0 "$START_PID" 2>/dev/null; then
    echo "DEMO_START_PROCESSO_VIVO=sim"
  else
    echo "DEMO_START_PROCESSO_VIVO=nao"
  fi
  # Fila de ponta a ponta (Runs #35/#36 — a asserção central da L1):
  # o runner enfileira um GenerateReportJob de verdade e espera o
  # relatório concluir; com o worker morto, o job fica parado na fila.
  if [ "$code" = "200" ]; then
    saida_job=$(bundle exec rails runner /tmp/job_fila.rb 2>&1)
    echo "$saida_job" | grep -E "^JOB_" || true
    if echo "$saida_job" | grep -q "^JOB_FILA="; then
      job_fila=$(echo "$saida_job" | sed -n "s/^JOB_FILA=//p" | head -n 1)
      job_processos=$(echo "$saida_job" | sed -n "s/^JOB_SIDEKIQ_PROCESSOS=//p" | head -n 1)
    else
      echo "--- runner da fila sem linhas JOB_ (trecho final da saída) ---"
      echo "$saida_job" | tail -n 15
      job_fila=erro-runner
      job_processos=nao-medido
    fi
  else
    job_fila=sem-porta
    job_processos=nao-medido
  fi
  if [ -n "$job_processos" ] && [ "$job_processos" != "nao-medido" ] && [ "$job_processos" -ge 1 ] 2>/dev/null; then
    echo "DEMO_START_SIDEKIQ_VIVO=sim"
  else
    echo "DEMO_START_SIDEKIQ_VIVO=nao"
  fi
  echo "DEMO_START_JOB_FILA=$job_fila"
  # Desfecho do setup pós-boot (Item B): espera o arquivo de status
  # sair de "rodando" (até ~120 s). No desenho antigo o arquivo não
  # existe: sem-arquivo é a medição honesta dele.
  setup_status=sem-arquivo
  for i in $(seq 1 60); do
    if [ -f tmp/demo-setup-status.txt ]; then
      setup_status=$(cat tmp/demo-setup-status.txt)
      [ "$setup_status" != "rodando" ] && break
    fi
    sleep 2
  done
  echo "DEMO_START_SETUP_STATUS=$setup_status"
  # Teste de supervisão (Item A): com o worker vivo, derruba SÓ ele
  # (TERM no pid do título "sidekiq ...") e exige o serviço inteiro
  # fora do ar em seguida — o supervisor honesto derruba tudo e o
  # Render reiniciaria; o desenho antigo (exec no Puma, trap morto)
  # nem tem worker vivo pra derrubar.
  if [ -n "$sidekiq_pid_vivo" ]; then
    kill -TERM "$sidekiq_pid_vivo" 2>/dev/null || true
    derrubou=nao
    for i in $(seq 1 20); do
      if ! kill -0 "$START_PID" 2>/dev/null; then
        derrubou=sim
        break
      fi
      sleep 2
    done
    if [ "$derrubou" = "sim" ]; then
      echo "DEMO_START_SUPERVISAO=derrubou-tudo"
    else
      echo "DEMO_START_SUPERVISAO=falhou"
    fi
  else
    echo "DEMO_START_SUPERVISAO=sem-worker-vivo"
  fi
  # Derrubada do que sobrou (o caminho de sempre: TERM no grupo,
  # KILL se a porta seguir respondendo).
  if kill -0 "$START_PID" 2>/dev/null; then
    kill -TERM -- "-$START_PID" 2>/dev/null || kill "$START_PID" 2>/dev/null || true
    sleep 4
  fi
  code_depois=$(curl -s -o /dev/null -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" http://localhost:3002/health || true)
  code_depois=${code_depois:-000}
  if [ "$code_depois" != "000" ]; then
    kill -KILL -- "-$START_PID" 2>/dev/null || true
    sleep 2
    code_depois=$(curl -s -o /dev/null -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" http://localhost:3002/health || true)
    code_depois=${code_depois:-000}
  fi
  if [ "$code_depois" = "000" ]; then
    echo "DEMO_START_ENCERRADO=sim"
  else
    echo "DEMO_START_ENCERRADO=nao (health ainda responde $code_depois)"
  fi
  echo "--- partida da demo: primeira exceção anunciada no log ---"
  INI=$(grep -n -m 1 -E "[A-Za-z_:]+(Error|Exception)\b|aborted!" /tmp/demo-start.log | cut -d: -f1)
  if [ -n "$INI" ]; then
    DE=$(( INI > 4 ? INI - 4 : 1 ))
    sed -n "${DE},$(( INI + 25 ))p" /tmp/demo-start.log
  else
    echo "(nenhuma exceção localizada no log da partida)"
  fi
  echo "--- partida da demo: últimas 20 linhas do log ---"
  tail -n 20 /tmp/demo-start.log
' > prova/logs/demo-start.log 2>&1
DEMO_START_EXIT=$?
echo "- Partida real da demo (Run #31) — \`bash bin/demo-start.sh\` (o dockerCommand do render.yaml) em produção, tmp/pids removido antes: exit $DEMO_START_EXIT (medições no log abaixo)" >> "$RES"
{ echo; echo "Partida real da demo — medições e log:"; echo '```'; cat prova/logs/demo-start.log; echo '```'; } >> "$RES"

DEMO_START_OK=nao
if grep -q '^DEMO_START_HEALTH=200$' prova/logs/demo-start.log \
  && grep -q '^DEMO_START_PIDFILE=presente$' prova/logs/demo-start.log \
  && grep -q '^DEMO_START_ERRO_TAGGED=nao$' prova/logs/demo-start.log \
  && { grep -q '^DEMO_START_HEALTH_DIRETO=200$' prova/logs/demo-start.log \
    || grep -q '^DEMO_START_HEALTH_DIRETO=308$' prova/logs/demo-start.log; } \
  && grep -q '^DEMO_START_SIDEKIQ_VIVO=sim$' prova/logs/demo-start.log \
  && grep -q '^DEMO_START_JOB_FILA=executado$' prova/logs/demo-start.log \
  && grep -q '^DEMO_START_SETUP_STATUS=ok$' prova/logs/demo-start.log \
  && grep -q '^DEMO_START_SUPERVISAO=derrubou-tudo$' prova/logs/demo-start.log \
  && grep -q '^DEMO_START_PROCESSO_VIVO=sim$' prova/logs/demo-start.log \
  && grep -q '^DEMO_START_ENCERRADO=sim$' prova/logs/demo-start.log; then
  DEMO_START_OK=sim
fi
echo "- Partida real da demo (Run #31) — veredito do passo: $DEMO_START_OK (exige DEMO_START_HEALTH=200 + DEMO_START_PIDFILE=presente + DEMO_START_ERRO_TAGGED=nao + DEMO_START_HEALTH_DIRETO em {200, 308} — ambiente equivalente ao do Render desde a Run #33 — + DEMO_START_SIDEKIQ_VIVO=sim + DEMO_START_JOB_FILA=executado + DEMO_START_SETUP_STATUS=ok + DEMO_START_SUPERVISAO=derrubou-tudo + DEMO_START_PROCESSO_VIVO=sim + DEMO_START_ENCERRADO=sim, desde a Run #35; TEMPO_PORTA/RSS são medições registradas, não portões)" >> "$RES"

# --- 3g. Sondas AUTENTICADAS em produção (Run #37 — defesa permanente) ------
# Os três defeitos medidos na demo viva (cabeçalho da Run #37, no topo
# deste arquivo) moram atrás de login ou em POST de formulário — o
# smoke (3d) é anônimo e o 3f só sonda /health e a fila, então nenhum
# passo os exercitava. Este passo sobe a partida real de novo (porta
# própria 3003, o mesmo ambiente equivalente ao do Render do 3f) e
# sonda com cookie jar e token CSRF de verdade:
#   (a) login da conta demo + GET /user_preferences/:id/edit → 200,
#       com os campos de preço máximo e nota mínima e a action do
#       form apontando pra rota real (a regressão do defeito A é o
#       form_with inferindo user_path, rota inexistente); desde a
#       Run #43, também o UPDATE de verdade (PATCH com max_price
#       novo e a releitura da tela mostrando o valor gravado) e os
#       nomes user[preferences][...] no HTML — o contrato que o
#       controller permite, que os helpers do builder com método
#       :"preferences[...]" quebravam duas vezes (public_send num
#       método inexistente e nome que não casava com o permit);
#   (b) três POSTs /users com o Accept que o Turbo envia: inválido
#       deliberado (senha curta + confirmação distinta, COM nome) e
#       os insumos exatos do teste do dono (e-mail com plus, SEM
#       nome — o form que o app serve não tem o campo) têm de
#       responder 422 com o erro VISÍVEL no corpo (error_explanation
#       + a mensagem da validação); o cadastro válido completo (COM
#       nome) tem de completar e entrar (a regressão do defeito B é
#       dupla: a resposta 200 que o Turbo não aplica, e o nome que
#       o sanitizer descarta por falta de permit);
#   (c) GET /recommendations e GET /wines/:id logados → 200, SEM a
#       sequência ${{ em nenhuma das duas páginas e COM um preço
#       formatado ($ seguido de dígito) nas recomendações (a
#       regressão do defeito C é o placeholder estilo Vue/Angular
#       renderizado cru);
#   (d) o motor pelas variáveis (Run #44 — correção nº 6), na conta
#       do cadastro válido da sonda (b3): a média com 0
#       recomendações não pode sair sem número; o PATCH COMPLETO
#       das preferências (números + uvas + regiões) tem de reler
#       gravado, caixas marcadas incluídas; a geração com os
#       limites apertados do cenário medido ao vivo (120/4.0) só
#       pode listar vinho dentro dos limites, com o porquê
#       verdadeiro; e regenerar na mesma conta depois de afrouxar
#       as preferências tem de TROCAR a lista (≤ 10, sem acumular)
#       — as regressões dos defeitos 6a (arrays que não persistem),
#       6b (limites ignorados e porquê decorativo) e 6c (regenerar
#       que não substitui), mais a minoria do "Average Score: %".
# O script das sondas é gravado no contêiner por heredoc (o mesmo
# padrão do runner da fila do 3f) e executado lá dentro.
$COMPOSE_PROVA exec -T prova sh -c "cat > /tmp/web_provas.sh" <<'WEBEOF'
export RAILS_ENV=production
export RESEND_API_KEY=re_dummy_web_provas
export SECRET_KEY_BASE=$(ruby -e "require \"securerandom\"; print SecureRandom.hex(64)")
export RAILS_SERVE_STATIC_FILES=1
export MAILER_FROM=onboarding@resend.dev
export MAILER_PROTOCOL=https
export PORT=3003
export RAILS_LOG_TO_STDOUT=true
export RENDER=true
export RENDER_EXTERNAL_HOSTNAME=wine-recommender-h3bi.onrender.com
export MALLOC_ARENA_MAX=2
HOST_DEMO=wine-recommender-h3bi.onrender.com
BASE=http://localhost:3003
rm -f tmp/demo-setup-status.txt
rm -rf tmp/pids
TURBO_ACCEPT="text/vnd.turbo-stream.html, text/html, application/xhtml+xml"

extrai_token() {
  grep -o 'name="authenticity_token" value="[^"]*"' "$1" | head -n 1 | sed -E 's/.*value="([^"]*)".*/\1/'
}
extrai_msgs() {
  grep -oE "Name[^<]{0,50}blank|Password[^<]{0,70}short|confirmation[^<]{0,50}match|Email[^<]{0,50}(blank|taken)" "$1" | head -n 3 | paste -sd';' -
}
erro_visivel() {
  if [ "$1" = "422" ] && grep -q "error_explanation" "$2"; then echo sim; else echo nao; fi
}
# Sessão carregada à mão (Runs #39–#41): o servidor está certo — o
# Set-Cookie da sessão chega completo (path=/; secure; httponly;
# samesite=lax, medido no header cru). Mas o curl da imagem da
# harness DESCARTA esse cookie ao guardar: ele tem a flag Secure (a
# sonda se apresenta como https via X-Forwarded-Proto, que é o que
# a borda do Render entrega) e a conexão local é http puro — o jar
# ficou com 131 bytes, só o cabeçalho, e todo POST caía no
# InvalidAuthenticityToken porque o token CSRF é amarrado à sessão
# que nunca voltava. O navegador de verdade, em https de ponta a
# ponta, guarda e devolve o cookie sozinho. A sonda faz o mesmo
# papel à mão: captura o Set-Cookie de cada resposta e o devolve no
# header Cookie da requisição seguinte (o login por esse caminho
# respondeu 303 na Run #40, com token e credenciais sempre certos).
SESSAO_DEMO=""
SESSAO_CAD=""
atualiza_sessao() {
  valor=$(grep -i '^set-cookie:' "$1" | grep -o '_wine_recommender_session=[^;]*' | tail -n 1 | cut -d= -f2-)
  if [ -n "$valor" ]; then
    printf -v "$2" '%s' "$valor"
  fi
}
cookie_hdr() {
  if [ -n "$1" ]; then
    printf '%s' "Cookie: _wine_recommender_session=$1"
  else
    printf '%s' "Cookie:"
  fi
}

# Fidelidade com a imagem do Render (Run #38): o Dockerfile do app
# precompila os assets no build (o comentário do próprio Dockerfile:
# config.assets.compile é false, então as tags do layout precisam
# dos arquivos com digest embutidos na imagem) — a demo viva
# renderiza as páginas porque a imagem dela os carrega. A imagem da
# harness (Dockerfile.prova) nunca precompilou, e sem isso TODA
# renderização de página em produção estoura no stylesheet_link_tag
# do layout (medido na Run #37: a página de login respondia 500, o
# token CSRF nunca era extraído de verdade e os POSTs caíam no 422
# genérico do Rails — a sonda media a falta dos assets, não o app).
# Precompilar aqui é a sonda se igualando à imagem publicada.
if bundle exec rails assets:precompile > /tmp/web-precompile.log 2>&1; then
  echo "WEB_ASSETS_PRECOMPILE=ok"
else
  echo "WEB_ASSETS_PRECOMPILE=falhou"
  tail -n 10 /tmp/web-precompile.log
fi

setsid bash bin/demo-start.sh > /tmp/web-start.log 2>&1 &
START_PID=$!
code=000
for i in $(seq 1 90); do
  if ! kill -0 "$START_PID" 2>/dev/null; then break; fi
  code=$(curl -s -o /dev/null -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" $BASE/health || true)
  code=${code:-000}
  [ "$code" = "200" ] && break
  sleep 2
done
echo "WEB_HEALTH=$code"
# O setup é pós-boot (desenho da L3): espera o desfecho dele antes de
# sondar — a conta demo nasce nele. Sem o arquivo, a sonda segue do
# mesmo jeito e o login mede a ausência.
setup_status=sem-arquivo
for i in $(seq 1 60); do
  if [ -f tmp/demo-setup-status.txt ]; then
    setup_status=$(cat tmp/demo-setup-status.txt)
    [ "$setup_status" != "rodando" ] && break
  fi
  sleep 2
done
echo "WEB_SETUP_STATUS=$setup_status"

# --- Login da conta demo -----------------------------------------------------
SIGNIN_STATUS=$(curl -s -o /tmp/web-signin.html -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" $BASE/users/sign_in)
echo "WEB_SIGNIN_STATUS=$SIGNIN_STATUS"
atualiza_sessao /tmp/web-h.txt SESSAO_DEMO
TOK=$(extrai_token /tmp/web-signin.html)
if [ -n "$TOK" ]; then
  echo "WEB_TOKEN_LOGIN=presente"
else
  echo "WEB_TOKEN_LOGIN=vazio"
fi
LOGIN_STATUS=$(curl -s -o /tmp/web-login.html -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_DEMO")" \
  --data-urlencode "authenticity_token=$TOK" \
  --data-urlencode "user[email]=demo@winerecommender.app" \
  --data-urlencode "user[password]=demo12345" \
  $BASE/users/sign_in)
echo "WEB_LOGIN_STATUS=$LOGIN_STATUS"
atualiza_sessao /tmp/web-h.txt SESSAO_DEMO
RAIZ_STATUS=$(curl -s -o /tmp/web-raiz.html -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_DEMO")" $BASE/)
echo "WEB_RAIZ_STATUS=$RAIZ_STATUS"
atualiza_sessao /tmp/web-h.txt SESSAO_DEMO
if grep -q "demo@winerecommender.app" /tmp/web-raiz.html; then
  echo "WEB_LOGIN=ok"
else
  echo "WEB_LOGIN=falhou"
fi
DEMO_ID=$(bundle exec rails runner "puts User.find_by(email: 'demo@winerecommender.app')&.id" 2>/dev/null | grep -E '^[0-9]+$' | tail -n 1)
echo "WEB_DEMO_ID=${DEMO_ID:-nao-encontrado}"

# --- (a) Tela de edição de preferências --------------------------------------
if [ -n "$DEMO_ID" ]; then
  PREF_STATUS=$(curl -s -o /tmp/web-pref.html -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_DEMO")" $BASE/user_preferences/$DEMO_ID/edit)
else
  PREF_STATUS=sem-id
  : > /tmp/web-pref.html
fi
echo "WEB_PREF_EDIT_STATUS=$PREF_STATUS"
if grep -q "Maximum Price" /tmp/web-pref.html && grep -q "Minimum Rating" /tmp/web-pref.html; then
  echo "WEB_PREF_CAMPOS=sim"
else
  echo "WEB_PREF_CAMPOS=nao"
fi
if [ -n "$DEMO_ID" ] && grep -q "action=\"/user_preferences/$DEMO_ID\"" /tmp/web-pref.html; then
  echo "WEB_PREF_FORM_ACTION=ok"
else
  echo "WEB_PREF_FORM_ACTION=errado"
fi
echo "WEB_PREF_TITULO=$(grep -o '<title>[^<]*</title>' /tmp/web-pref.html | head -n 1)"
# Defesa permanente (Run #42): se a tela falhar, o trecho da exceção
# do log do servidor entra no resultado — a Run #41 mediu o 500 sem
# o log junto e a causa exata ficou fora do alcance do resultado.
echo "--- exceção da tela de preferências (log do servidor) ---"
grep -E 'Started GET "/user_preferences|Template::Error|NoMethodError|undefined method' /tmp/web-start.log | head -n 12
if grep -q 'name="user\[preferences\]\[grape_types\]' /tmp/web-pref.html && grep -q 'name="user\[preferences\]\[max_price\]"' /tmp/web-pref.html; then
  echo "WEB_PREF_CAMPOS_NOMES=sim"
else
  echo "WEB_PREF_CAMPOS_NOMES=nao"
fi
# (a2) O update de verdade (Run #43): a tela abrir não basta — o
# critério da demo é a preferência MUDAR e ficar gravada. POST com
# _method=patch (o que o form local faz), o token CSRF do próprio
# form e os dois escalares com max_price novo (999); depois a tela
# é relida e o valor novo tem de estar no campo. Os arrays
# (grape_types/regions) têm o contrato pinado pelos nomes no HTML
# acima; aqui vão os escalares pra não limpar os arrays da conta
# demo no banco da harness.
if [ -n "$DEMO_ID" ]; then
  TOK_PREF=$(extrai_token /tmp/web-pref.html)
  UPDATE_STATUS=$(curl -s -o /tmp/web-pref-update.html -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_DEMO")" \
    --data-urlencode "authenticity_token=$TOK_PREF" \
    --data-urlencode "_method=patch" \
    --data-urlencode "user[preferences][max_price]=999" \
    --data-urlencode "user[preferences][min_rating]=3.5" \
    $BASE/user_preferences/$DEMO_ID)
  atualiza_sessao /tmp/web-h.txt SESSAO_DEMO
  PREF2_STATUS=$(curl -s -o /tmp/web-pref2.html -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_DEMO")" $BASE/user_preferences/$DEMO_ID/edit)
else
  UPDATE_STATUS=sem-id
  PREF2_STATUS=sem-id
  : > /tmp/web-pref2.html
fi
echo "WEB_PREF_UPDATE_STATUS=$UPDATE_STATUS"
echo "WEB_PREF_RELEITURA_STATUS=$PREF2_STATUS"
if grep -q 'value="999"' /tmp/web-pref2.html; then
  echo "WEB_PREF_UPDATE_VALOR=sim"
else
  echo "WEB_PREF_UPDATE_VALOR=nao"
fi

# --- (b) Cadastros ------------------------------------------------------------
faz_cadastro() {
  curl -s -o /tmp/web-signup.html -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/users/sign_up
  atualiza_sessao /tmp/web-h.txt SESSAO_CAD
  tok_cad=$(extrai_token /tmp/web-signup.html)
  CAD_STATUS=$(curl -s -o "$CAD_SAIDA" -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" \
    -H "Accept: $TURBO_ACCEPT" \
    --data-urlencode "authenticity_token=$tok_cad" \
    "${CAMPOS[@]}" \
    $BASE/users)
  atualiza_sessao /tmp/web-h.txt SESSAO_CAD
}
# (b1) Inválido deliberado: senha curta + confirmação distinta, COM nome.
CAD_SAIDA=/tmp/web-cad-invalido.html
CAMPOS=(
  --data-urlencode "user[name]=Prova Invalido"
  --data-urlencode "user[email]=prova-invalido@winerecommender.app"
  --data-urlencode "user[password]=abc"
  --data-urlencode "user[password_confirmation]=xyz-distinta"
)
faz_cadastro
echo "WEB_CADASTRO_INVALIDO_STATUS=$CAD_STATUS"
echo "WEB_CADASTRO_INVALIDO_ERRO_VISIVEL=$(erro_visivel "$CAD_STATUS" /tmp/web-cad-invalido.html)"
echo "WEB_CADASTRO_INVALIDO_MSG=$(extrai_msgs /tmp/web-cad-invalido.html)"
# (b2) Os insumos EXATOS do teste do dono na demo viva: e-mail com
# plus, senha forte, confirmação igual — e nenhum nome, porque o form
# que o app serve não tem o campo.
CAD_SAIDA=/tmp/web-cad-teste.html
CAMPOS=(
  --data-urlencode "user[email]=contato.gcsolutions+winedemo@gmail.com"
  --data-urlencode "user[password]=DemoTeste123!"
  --data-urlencode "user[password_confirmation]=DemoTeste123!"
)
faz_cadastro
echo "WEB_CADASTRO_TESTE_STATUS=$CAD_STATUS"
echo "WEB_CADASTRO_TESTE_ERRO_VISIVEL=$(erro_visivel "$CAD_STATUS" /tmp/web-cad-teste.html)"
echo "WEB_CADASTRO_TESTE_MSG=$(extrai_msgs /tmp/web-cad-teste.html)"
if grep -qE "Name[^<]{0,50}blank" /tmp/web-cad-teste.html; then
  echo "WEB_CADASTRO_TESTE_MSG_NOME=sim"
else
  echo "WEB_CADASTRO_TESTE_MSG_NOME=nao"
fi
# (b3) Válido completo: COM nome nos parâmetros — prova a camada do
# sanitizer (sem o permit de :name no sign_up, o nome é descartado e
# este cadastro falha como os outros dois).
CAD_SAIDA=/tmp/web-cad-valido.html
CAMPOS=(
  --data-urlencode "user[name]=Prova Cadastro"
  --data-urlencode "user[email]=prova-cadastro@winerecommender.app"
  --data-urlencode "user[password]=ProvaCadastro123"
  --data-urlencode "user[password_confirmation]=ProvaCadastro123"
)
faz_cadastro
echo "WEB_CADASTRO_VALIDO_STATUS=$CAD_STATUS"
curl -s -o /tmp/web-cad-raiz.html -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/ > /tmp/web-cad-raiz-status.txt
echo "WEB_CADASTRO_VALIDO_RAIZ_STATUS=$(cat /tmp/web-cad-raiz-status.txt)"
atualiza_sessao /tmp/web-h.txt SESSAO_CAD
if grep -q "prova-cadastro@winerecommender.app" /tmp/web-cad-raiz.html; then
  echo "WEB_CADASTRO_VALIDO_ENTROU=sim"
else
  echo "WEB_CADASTRO_VALIDO_ENTROU=nao"
fi

# --- (c) Recomendações e ficha do vinho ---------------------------------------
REC_STATUS=$(curl -s -o /tmp/web-rec.html -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_DEMO")" $BASE/recommendations)
echo "WEB_RECOMENDACOES_STATUS=$REC_STATUS"
if grep -qF '${{' /tmp/web-rec.html; then
  echo "WEB_RECOMENDACOES_PLACEHOLDER=presente"
else
  echo "WEB_RECOMENDACOES_PLACEHOLDER=ausente"
fi
if grep -qE '\$[0-9]' /tmp/web-rec.html; then
  echo "WEB_RECOMENDACOES_PRECO=sim"
else
  echo "WEB_RECOMENDACOES_PRECO=nao"
fi
WINE_ID=$(bundle exec rails runner "puts Wine.first&.id" 2>/dev/null | grep -E '^[0-9]+$' | tail -n 1)
if [ -n "$WINE_ID" ]; then
  VINHO_STATUS=$(curl -s -o /tmp/web-vinho.html -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_DEMO")" $BASE/wines/$WINE_ID)
else
  VINHO_STATUS=sem-id
  : > /tmp/web-vinho.html
fi
echo "WEB_VINHO_STATUS=$VINHO_STATUS"
if grep -qF '${{' /tmp/web-vinho.html; then
  echo "WEB_VINHO_PLACEHOLDER=presente"
else
  echo "WEB_VINHO_PLACEHOLDER=ausente"
fi

# --- (d) O motor pelas variáveis (Run #44 — correção nº 6) --------------------
# A conta é a do cadastro válido da sonda (b3): nasce sem
# recomendações e com as preferências padrão — o palco limpo pros
# três defeitos medidos ao vivo pelo dono (6a: arrays de checkboxes
# não persistem; 6b: a geração ignora max_price/min_rating e o
# porquê é decorativo; 6c: regenerar não substitui a lista) e pra
# minoria do "Average Score: %" sem número.
CAD_ID=$(bundle exec rails runner "puts User.find_by(email: 'prova-cadastro@winerecommender.app')&.id" 2>/dev/null | grep -E '^[0-9]+$' | tail -n 1)
echo "WEB_MOTOR_CAD_ID=${CAD_ID:-nao-encontrado}"

# (d0) Minoria (i): com 0 recomendações, a média não pode sair
# vazia ("Average Score: %").
curl -s -o /tmp/web-motor-zero.html -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/recommendations > /dev/null
if grep -q 'Average Score:</strong> %' /tmp/web-motor-zero.html; then
  echo "WEB_MEDIA_ZERO=quebrado"
else
  echo "WEB_MEDIA_ZERO=ok"
fi
# Medição da minoria (ii) — quantas fontes .js DISTINTAS do
# Bootstrap a página servida carrega (o layout com o bundle do CDN
# + o ESM do importmap = 2; fonte única = 1). Medição, não portão:
# o clique do menu só se prova em campo.
echo "WEB_BOOTSTRAP_FONTES_JS=$(grep -oE 'https://[^"]*bootstrap[^"]*\.js' /tmp/web-motor-zero.html | sort -u | wc -l)"

# (d1) O alvo determinístico da rodada: o primeiro vinho do
# catálogo (por id) que passa nos limites do cenário medido ao
# vivo (max_price=120, min_rating=4.0). A uva e a região DELE viram
# as preferências salvas em (d2) — assim o casamento de uva/região
# é garantido pelo dado, não pela sorte do seed.
ALVO_LINHA=$(bundle exec rails runner "w = Wine.where('price <= ?', 120).where('rating >= ?', 4.0).order(:id).first; puts(w ? [w.name, w.grape_type, w.region].join('|') : 'nenhum')" 2>/dev/null | grep -E '\||nenhum' | tail -n 1)
ALVO_NOME=$(printf '%s' "$ALVO_LINHA" | cut -d'|' -f1)
ALVO_UVA=$(printf '%s' "$ALVO_LINHA" | cut -d'|' -f2)
ALVO_REGIAO=$(printf '%s' "$ALVO_LINHA" | cut -d'|' -f3)
echo "WEB_MOTOR_ALVO=${ALVO_LINHA:-nao-encontrado}"
OUTRA_UVA="Syrah"
[ "$ALVO_UVA" = "Syrah" ] && OUTRA_UVA="Grenache"

caixa_marcada() {
  if grep -o "<input[^>]*value=\"$2\"[^>]*>" "$1" | grep -q "checked"; then echo sim; else echo nao; fi
}

# (d2) O PATCH COMPLETO das preferências (defeito 6a): números +
# uva + região, com o campo oculto vazio na frente de cada array —
# o envio exato que o form faz. A releitura tem de mostrar os
# números gravados e as caixas do alvo MARCADAS (e uma uva não
# escolhida, desmarcada).
if [ -n "$CAD_ID" ] && [ "$ALVO_NOME" != "nenhum" ] && [ -n "$ALVO_NOME" ]; then
  curl -s -o /tmp/web-motor-edit.html -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/user_preferences/$CAD_ID/edit > /dev/null
  TOK_MOTOR=$(extrai_token /tmp/web-motor-edit.html)
  COMPLETA_STATUS=$(curl -s -o /tmp/web-motor-patch.html -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" \
    --data-urlencode "authenticity_token=$TOK_MOTOR" \
    --data-urlencode "_method=patch" \
    --data-urlencode "user[name]=Prova Cadastro" \
    --data-urlencode "user[preferences][max_price]=120" \
    --data-urlencode "user[preferences][min_rating]=4.0" \
    --data-urlencode "user[preferences][grape_types][]=" \
    --data-urlencode "user[preferences][grape_types][]=$ALVO_UVA" \
    --data-urlencode "user[preferences][regions][]=" \
    --data-urlencode "user[preferences][regions][]=$ALVO_REGIAO" \
    $BASE/user_preferences/$CAD_ID)
  atualiza_sessao /tmp/web-h.txt SESSAO_CAD
  curl -s -o /tmp/web-motor-edit2.html -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/user_preferences/$CAD_ID/edit > /dev/null
else
  COMPLETA_STATUS=sem-alvo-ou-id
  : > /tmp/web-motor-edit2.html
fi
echo "WEB_PREF_COMPLETA_STATUS=$COMPLETA_STATUS"
if grep -q 'value="120"' /tmp/web-motor-edit2.html && grep -q 'value="4.0"' /tmp/web-motor-edit2.html; then
  echo "WEB_PREF_COMPLETA_NUMEROS=sim"
else
  echo "WEB_PREF_COMPLETA_NUMEROS=nao"
fi
echo "WEB_PREF_COMPLETA_UVAS=$(caixa_marcada /tmp/web-motor-edit2.html "$ALVO_UVA")"
echo "WEB_PREF_COMPLETA_REGIOES=$(caixa_marcada /tmp/web-motor-edit2.html "$ALVO_REGIAO")"
if [ "$(caixa_marcada /tmp/web-motor-edit2.html "$OUTRA_UVA")" = "nao" ]; then
  echo "WEB_PREF_COMPLETA_NEGATIVO=sim"
else
  echo "WEB_PREF_COMPLETA_NEGATIVO=nao"
fi

# (d3) A geração apertada pela tela (defeito 6b): POST de verdade
# no /recommendations, espera a fila executar e lê a lista dos
# cartões. Todo preço ≤ 120, toda nota ≥ 4.0, o alvo presente e o
# porquê DELE com as duas cláusulas de casamento.
gera_e_espera() {
  # $1 = arquivo da página final; $2 (opcional) = arquivo com os
  # nomes da lista ANTERIOR — na regeneração a lista velha já está
  # em pé (total ≥ 1 desde o primeiro segundo não prova nada), e a
  # espera só termina quando a lista TROCA ou o tempo esgota.
  curl -s -o /tmp/web-motor-ger.html -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/recommendations > /dev/null
  tok_ger=$(extrai_token /tmp/web-motor-ger.html)
  GER_POST_STATUS=$(curl -s -o /dev/null -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" \
    --data-urlencode "authenticity_token=$tok_ger" \
    $BASE/recommendations)
  atualiza_sessao /tmp/web-h.txt SESSAO_CAD
  # A função roda em subshell (a chamada captura a saída): o status
  # do POST e a sessão renovada voltam por arquivo, não por variável.
  printf '%s' "$GER_POST_STATUS" > /tmp/web-motor-post-status.txt
  printf '%s' "$SESSAO_CAD" > /tmp/web-motor-sessao.txt
  total_lido=0
  for i in $(seq 1 24); do
    curl -s -o "$1" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/recommendations > /dev/null
    total_lido=$(grep -oE 'Total Recommendations:</strong> [0-9]+' "$1" | grep -oE '[0-9]+$' | tail -n 1)
    total_lido=${total_lido:-0}
    if [ -n "${2:-}" ]; then
      grep -oE '<h5 class="card-title">[^<]+' "$1" | sed 's/<h5 class="card-title">//' > /tmp/web-motor-agora-nomes.txt
      if [ "$total_lido" -ge 1 ] && ! cmp -s "$2" /tmp/web-motor-agora-nomes.txt; then break; fi
    else
      [ "$total_lido" -ge 1 ] && break
    fi
    sleep 5
  done
  sleep 3
  curl -s -o "$1" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/recommendations > /dev/null
  total_lido=$(grep -oE 'Total Recommendations:</strong> [0-9]+' "$1" | grep -oE '[0-9]+$' | tail -n 1)
  printf '%s' "${total_lido:-0}"
}
TIGHT_TOTAL=$(gera_e_espera /tmp/web-motor-tight.html)
GER_POST_STATUS=$(cat /tmp/web-motor-post-status.txt 2>/dev/null)
SESSAO_CAD=$(cat /tmp/web-motor-sessao.txt 2>/dev/null)
echo "WEB_GER_TIGHT_POST=$GER_POST_STATUS"
echo "WEB_GER_TIGHT_TOTAL=$TIGHT_TOTAL"
grep -oE '<h5 class="card-title">[^<]+' /tmp/web-motor-tight.html | sed 's/<h5 class="card-title">//' > /tmp/web-motor-tight-nomes.txt
echo "WEB_GER_TIGHT_NOMES=$(paste -sd';' /tmp/web-motor-tight-nomes.txt)"
TIGHT_PRECOS=$(grep -oE '<strong>\$[0-9]+(\.[0-9]+)?</strong>' /tmp/web-motor-tight.html | grep -oE '[0-9]+(\.[0-9]+)?' | paste -sd' ' -)
TIGHT_NOTAS=$(grep -oE 'text-dark">[0-9]+(\.[0-9]+)?/5' /tmp/web-motor-tight.html | sed -E 's/^text-dark">([0-9.]+)\/5$/\1/' | paste -sd' ' -)
echo "WEB_GER_TIGHT_PRECOS=$TIGHT_PRECOS"
echo "WEB_GER_TIGHT_NOTAS=$TIGHT_NOTAS"
N_TIGHT=$(grep -c . /tmp/web-motor-tight-nomes.txt || true)
if [ "$N_TIGHT" -ge 1 ] && printf '%s\n' $TIGHT_PRECOS | awk '$1 > 120 {bad=1} END{exit bad}' && [ "$(printf '%s' "$TIGHT_PRECOS" | wc -w)" = "$N_TIGHT" ]; then
  echo "WEB_GER_TIGHT_PRECOS_OK=sim"
else
  echo "WEB_GER_TIGHT_PRECOS_OK=nao"
fi
if [ "$N_TIGHT" -ge 1 ] && printf '%s\n' $TIGHT_NOTAS | awk '$1 < 4.0 {bad=1} END{exit bad}' && [ "$(printf '%s' "$TIGHT_NOTAS" | wc -w)" = "$N_TIGHT" ]; then
  echo "WEB_GER_TIGHT_NOTAS_OK=sim"
else
  echo "WEB_GER_TIGHT_NOTAS_OK=nao"
fi
if grep -Fxq "$ALVO_NOME" /tmp/web-motor-tight-nomes.txt; then
  echo "WEB_GER_TIGHT_ALVO=sim"
else
  echo "WEB_GER_TIGHT_ALVO=nao"
fi
PORQUE_ALVO=$(awk -v nome="$ALVO_NOME" 'index($0, nome) {flag=1} flag && /Why recommended/ {print; exit}' /tmp/web-motor-tight.html)
echo "WEB_GER_TIGHT_PORQUE_TEXTO=$PORQUE_ALVO"
case "$PORQUE_ALVO" in
  *"Matches your preferred grape type"*"In your preferred region"*) echo "WEB_GER_TIGHT_PORQUE=sim" ;;
  *) echo "WEB_GER_TIGHT_PORQUE=nao" ;;
esac

# (d4) A regeneração na MESMA conta (defeito 6c): afrouxa as
# preferências (500/2.5, sem uvas/regiões) e gera de novo — a
# lista tem de TROCAR e continuar ≤ 10 (substituir, não acumular).
if [ -n "$CAD_ID" ]; then
  curl -s -o /tmp/web-motor-edit3.html -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" $BASE/user_preferences/$CAD_ID/edit > /dev/null
  TOK_MOTOR2=$(extrai_token /tmp/web-motor-edit3.html)
  FROUXA_STATUS=$(curl -s -o /dev/null -w "%{http_code}" -D /tmp/web-h.txt -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" -H "$(cookie_hdr "$SESSAO_CAD")" \
    --data-urlencode "authenticity_token=$TOK_MOTOR2" \
    --data-urlencode "_method=patch" \
    --data-urlencode "user[name]=Prova Cadastro" \
    --data-urlencode "user[preferences][max_price]=500" \
    --data-urlencode "user[preferences][min_rating]=2.5" \
    --data-urlencode "user[preferences][grape_types][]=" \
    --data-urlencode "user[preferences][regions][]=" \
    $BASE/user_preferences/$CAD_ID)
  atualiza_sessao /tmp/web-h.txt SESSAO_CAD
else
  FROUXA_STATUS=sem-id
fi
echo "WEB_GER_REGEN_PATCH=$FROUXA_STATUS"
REGEN_TOTAL=$(gera_e_espera /tmp/web-motor-regen.html /tmp/web-motor-tight-nomes.txt)
GER_POST_STATUS=$(cat /tmp/web-motor-post-status.txt 2>/dev/null)
SESSAO_CAD=$(cat /tmp/web-motor-sessao.txt 2>/dev/null)
echo "WEB_GER_REGEN_POST=$GER_POST_STATUS"
echo "WEB_GER_REGEN_TOTAL=$REGEN_TOTAL"
grep -oE '<h5 class="card-title">[^<]+' /tmp/web-motor-regen.html | sed 's/<h5 class="card-title">//' > /tmp/web-motor-regen-nomes.txt
echo "WEB_GER_REGEN_NOMES=$(paste -sd';' /tmp/web-motor-regen-nomes.txt)"
if [ "$REGEN_TOTAL" -ge 1 ] && [ "$REGEN_TOTAL" -le 10 ]; then
  echo "WEB_GER_REGEN_COUNT_OK=sim"
else
  echo "WEB_GER_REGEN_COUNT_OK=nao"
fi
if cmp -s /tmp/web-motor-tight-nomes.txt /tmp/web-motor-regen-nomes.txt; then
  echo "WEB_GER_REGEN_MUDOU=nao"
else
  echo "WEB_GER_REGEN_MUDOU=sim"
fi

# (d5) O sinal de score das uvas/regiões (defeito 6b, segunda
# metade), por runner — determinístico onde a tela é sorte: dois
# usuários descartáveis com os MESMOS números (120/4.0), um com a
# uva/região do alvo nas preferências e outro sem; o score do
# alvo tem de ser MAIOR no primeiro. Os dois são destruídos no
# fim (dependent: :destroy leva as recomendações junto).
SINAL_LINHA=$(bundle exec rails runner "alvo = Wine.where('price <= ?', 120).where('rating >= ?', 4.0).order(:id).first; if alvo.nil?; puts 'SINAL_SEM_ALVO'; else; base = {'grape_types' => [], 'regions' => [], 'max_price' => 120, 'min_rating' => 4.0, 'flavor_profile' => []}; com = base.merge('grape_types' => [alvo.grape_type], 'regions' => [alvo.region]); u1 = User.create!(name: 'Sonda Sinal Sem', email: 'sonda-sinal-sem@winerecommender.app', password: 'SondaSinal123', password_confirmation: 'SondaSinal123', preferences: base); u2 = User.create!(name: 'Sonda Sinal Com', email: 'sonda-sinal-com@winerecommender.app', password: 'SondaSinal123', password_confirmation: 'SondaSinal123', preferences: com); Recommendation.generate_for_user(u1); Recommendation.generate_for_user(u2); s1 = u1.recommendations.find_by(wine_id: alvo.id)&.score; s2 = u2.recommendations.find_by(wine_id: alvo.id)&.score; puts \"SINAL_SEM=#{s1} COM=#{s2}\"; u1.destroy; u2.destroy; end" 2>/dev/null | grep -E 'SINAL' | tail -n 1)
echo "WEB_GER_SINAL_LINHA=${SINAL_LINHA:-sem-linha}"
SINAL_SEM=$(printf '%s' "$SINAL_LINHA" | sed -E 's/.*SINAL_SEM=([0-9.]+).*/\1/')
SINAL_COM=$(printf '%s' "$SINAL_LINHA" | sed -E 's/.* COM=([0-9.]+).*/\1/')
if [ -n "$SINAL_SEM" ] && [ -n "$SINAL_COM" ] && awk -v a="$SINAL_SEM" -v b="$SINAL_COM" 'BEGIN{exit !(b > a)}'; then
  echo "WEB_GER_SINAL_SCORE=sim"
else
  echo "WEB_GER_SINAL_SCORE=nao"
fi

# --- Derrubada -----------------------------------------------------------------
if kill -0 "$START_PID" 2>/dev/null; then
  kill -TERM -- "-$START_PID" 2>/dev/null || kill "$START_PID" 2>/dev/null || true
  sleep 4
fi
code_depois=$(curl -s -o /dev/null -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" $BASE/health || true)
code_depois=${code_depois:-000}
if [ "$code_depois" != "000" ]; then
  kill -KILL -- "-$START_PID" 2>/dev/null || true
  sleep 2
  code_depois=$(curl -s -o /dev/null -w "%{http_code}" -H "X-Forwarded-Proto: https" -H "Host: $HOST_DEMO" $BASE/health || true)
  code_depois=${code_depois:-000}
fi
if [ "$code_depois" = "000" ]; then
  echo "WEB_ENCERRADO=sim"
else
  echo "WEB_ENCERRADO=nao (health ainda responde $code_depois)"
fi
echo "--- partida das sondas web: últimas 15 linhas do log ---"
tail -n 15 /tmp/web-start.log
WEBEOF
$COMPOSE_PROVA exec -T prova bash /tmp/web_provas.sh > prova/logs/web-provas.log 2>&1
WEB_PROVAS_EXIT=$?
echo "- Sondas autenticadas em produção (Run #37) — login + preferências + cadastros + recomendações/ficha, contra a partida real (porta 3003): exit $WEB_PROVAS_EXIT (medições no log abaixo)" >> "$RES"
{ echo; echo "Sondas autenticadas — medições e log:"; echo '```'; cat prova/logs/web-provas.log; echo '```'; } >> "$RES"

WEB_PROVAS_OK=nao
if grep -q '^WEB_LOGIN=ok$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_EDIT_STATUS=200$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_CAMPOS=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_FORM_ACTION=ok$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_CAMPOS_NOMES=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_UPDATE_STATUS=302$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_UPDATE_VALOR=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_CADASTRO_INVALIDO_STATUS=422$' prova/logs/web-provas.log \
  && grep -q '^WEB_CADASTRO_INVALIDO_ERRO_VISIVEL=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_CADASTRO_TESTE_STATUS=422$' prova/logs/web-provas.log \
  && grep -q '^WEB_CADASTRO_TESTE_ERRO_VISIVEL=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_CADASTRO_TESTE_MSG_NOME=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_CADASTRO_VALIDO_ENTROU=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_RECOMENDACOES_STATUS=200$' prova/logs/web-provas.log \
  && grep -q '^WEB_RECOMENDACOES_PLACEHOLDER=ausente$' prova/logs/web-provas.log \
  && grep -q '^WEB_RECOMENDACOES_PRECO=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_VINHO_PLACEHOLDER=ausente$' prova/logs/web-provas.log \
  && grep -q '^WEB_MEDIA_ZERO=ok$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_COMPLETA_STATUS=302$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_COMPLETA_NUMEROS=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_COMPLETA_UVAS=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_COMPLETA_REGIOES=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_PREF_COMPLETA_NEGATIVO=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_GER_TIGHT_PRECOS_OK=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_GER_TIGHT_NOTAS_OK=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_GER_TIGHT_ALVO=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_GER_TIGHT_PORQUE=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_GER_REGEN_COUNT_OK=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_GER_REGEN_MUDOU=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_GER_SINAL_SCORE=sim$' prova/logs/web-provas.log \
  && grep -q '^WEB_ENCERRADO=sim$' prova/logs/web-provas.log; then
  WEB_PROVAS_OK=sim
fi
echo "- Sondas autenticadas em produção (Run #37) — veredito do passo: $WEB_PROVAS_OK (exige WEB_LOGIN=ok + WEB_PREF_EDIT_STATUS=200 + WEB_PREF_CAMPOS=sim + WEB_PREF_FORM_ACTION=ok + WEB_PREF_CAMPOS_NOMES=sim + WEB_PREF_UPDATE_STATUS=302 + WEB_PREF_UPDATE_VALOR=sim + WEB_CADASTRO_INVALIDO_STATUS=422 + WEB_CADASTRO_INVALIDO_ERRO_VISIVEL=sim + WEB_CADASTRO_TESTE_STATUS=422 + WEB_CADASTRO_TESTE_ERRO_VISIVEL=sim + WEB_CADASTRO_TESTE_MSG_NOME=sim + WEB_CADASTRO_VALIDO_ENTROU=sim + WEB_RECOMENDACOES_STATUS=200 + WEB_RECOMENDACOES_PLACEHOLDER=ausente + WEB_RECOMENDACOES_PRECO=sim + WEB_VINHO_PLACEHOLDER=ausente + WEB_ENCERRADO=sim; desde a Run #44, também o motor pelas variáveis: WEB_MEDIA_ZERO=ok + WEB_PREF_COMPLETA_STATUS=302 + WEB_PREF_COMPLETA_NUMEROS=sim + WEB_PREF_COMPLETA_UVAS=sim + WEB_PREF_COMPLETA_REGIOES=sim + WEB_PREF_COMPLETA_NEGATIVO=sim + WEB_GER_TIGHT_PRECOS_OK=sim + WEB_GER_TIGHT_NOTAS_OK=sim + WEB_GER_TIGHT_ALVO=sim + WEB_GER_TIGHT_PORQUE=sim + WEB_GER_REGEN_COUNT_OK=sim + WEB_GER_REGEN_MUDOU=sim + WEB_GER_SINAL_SCORE=sim)" >> "$RES"

# --- Veredito -----------------------------------------------------------------
echo >> "$RES"
if [ "$HTTP_STATUS" = "200" ] && [ "$RSPEC_EXIT" -eq 0 ] && [ "$PROD_SMOKE_OK" = "sim" ] && [ "$DEMO_START_OK" = "sim" ] && [ "$WEB_PROVAS_OK" = "sim" ]; then
  echo "**Veredito: FUNÇÃO PROVADA — boot + HTTP $HTTP_STATUS em /health, RSpec verde ($RSPEC_SUMMARY), smoke de produção verde (environment de produção carregado + mailer :resend conferido), partida real da demo verde (bin/demo-start.sh até o /health 200, com o pidfile gravado, no ambiente equivalente ao do Render, com a sonda direta sem X-Forwarded-Proto respondida pelo app, o worker Sidekiq vivo no Redis, um job enfileirado e executado de ponta a ponta, o setup pós-boot concluído e a supervisão derrubando o serviço inteiro quando o worker morre) e sondas autenticadas verdes (login da conta demo, tela de preferências abrindo com os campos e a action certa, cadastros inválidos respondendo 422 com o erro visível, cadastro válido entrando, e recomendações/ficha do vinho sem placeholder cru e com preço formatado).**" >> "$RES"
else
  echo "**Veredito: NÃO PROVADO nesta execução — HTTP=$HTTP_STATUS, RSpec exit=$RSPEC_EXIT ($RSPEC_SUMMARY), smoke de produção=$PROD_SMOKE_OK, partida da demo=$DEMO_START_OK, sondas autenticadas=$WEB_PROVAS_OK. Diagnóstico nos logs acima.**" >> "$RES"
fi

$COMPOSE_PROVA down -v > /dev/null 2>&1 || true
exit 0
