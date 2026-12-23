# frozen_string_literal: true

# Preparação idempotente da demonstração pública. Roda no boot da demo
# (bin/demo-start.sh), logo depois do db:prepare. Pode rodar quantas
# vezes for: cada passo confere antes de criar.
#
# 1. Catálogo: o db:prepare só semeia banco recém-criado, e o banco do
#    Neon já nasce existindo (só recebe as migrations) — então, se o
#    catálogo estiver vazio, o seed do próprio repo é carregado aqui.
# 2. Conta de demonstração publicada na página do portfólio:
#    demo@winerecommender.app / demo12345 — já nasce com recomendações.
# 3. Um relatório pronto, pra o visitante baixar pela tela sem depender
#    da fila nem do e-mail.

if Wine.count.zero?
  puts "[demo] catálogo vazio — carregando db/seeds.rb..."
  load Rails.root.join("db/seeds.rb").to_s
end

demo = User.find_or_initialize_by(email: "demo@winerecommender.app")
demo.name = "Conta Demonstração"
demo.password = "demo12345"
demo.password_confirmation = "demo12345"
demo.grape_types = Wine::GRAPE_TYPES.first(3)
demo.regions = Wine::REGIONS.first(3)
demo.max_price = 150
demo.min_rating = 3.5
demo.save!
puts "[demo] conta de demonstração pronta: #{demo.email}"

Recommendation.generate_for_user(demo) if demo.recommendations.empty?

if demo.reports.where(status: :completed).none?
  begin
    report = demo.reports.create!(report_type: "pdf")
    # O perform é chamado direto, como a prova mediu (diagnóstico D1,
    # Run #24): o relatório nasce pronto e o download pela tela não
    # depende de fila.
    GenerateReportJob.new.perform(report.id)
    puts "[demo] relatório de demonstração: ##{report.id} (#{report.reload.status})"
  rescue => e
    # A demo sobe mesmo se o caminho do relatório falhar no boot;
    # a falha fica nomeada no log em vez de derrubar o serviço.
    puts "[demo] AVISO: relatório de demonstração não gerado no boot: #{e.class}: #{e.message}"
  end
end
