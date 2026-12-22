# Diagnóstico D1 (Run #24) — conferência instrumentada do estado do
# GenerateReportJob, executada ANTES da correção do factory de report.
#
# Executado pela harness (prova/run-prova.sh, passo 3a-quinquies) via
# `bundle exec rails runner` dentro do serviço prova, DEPOIS da
# recriação do banco só do schema (passo 3a-quater) e ANTES da suíte.
# Diagnóstico puro: nenhum arquivo do app ou de spec é alterado, e os
# registros criados aqui nascem dentro de uma transação revertida no
# fim (o banco da suíte não é contaminado) — mesmo padrão do
# diagnóstico da Etapa 2 (Run #22).
#
# O que ele faz: monta o cenário exato do exemplo
# spec/jobs/generate_report_job_spec.rb:23 ("updates report status to
# processing") — user + report do tipo pdf criado pelo factory (que
# hoje nasce com status 'completed', o estado terminal) + 5
# recommendations desse user — roda o GenerateReportJob de verdade e
# imprime o observável do ciclo: status pós-perform, file_path, delta
# de e-mails entregues e o subject/destinatário do último e-mail.
#
# É a conferência que a minuta do plano aprovado manda fazer ANTES de
# corrigir: a previsão registrada é status 'completed' + subject
# "Your Wine Report is Ready for Download!" + 1 delivery — enterrando
# de vez a teoria da exceção resgatada invisível (se o rescue do job
# disparasse, o status final seria 'failed' e o subject seria o do
# report_failed). Se a conferência desmentir a previsão, o item D1
# muda de camada e volta pra decisão, sem correção.

puts "D1_DIAGNOSTICO=INICIO"
begin
  unless defined?(FactoryBot)
    raise "FactoryBot não está carregado neste rails runner"
  end

  ActionMailer::Base.deliveries.clear

  ActiveRecord::Base.transaction do
    user = FactoryBot.create(:user)
    report = FactoryBot.create(:report, user: user, report_type: "pdf")
    FactoryBot.create_list(:recommendation, 5, user: user)

    puts "D1_CENARIO=report_id=#{report.id} report_status_inicial=#{report.status} report_type=#{report.report_type} recommendations=#{report.recommendations_data.count}"

    deliveries_before = ActionMailer::Base.deliveries.count
    GenerateReportJob.new.perform(report.id)
    report.reload

    puts "D1_STATUS_POS_PERFORM=#{report.status}"
    puts "D1_FILE_PATH=#{report.file_path.inspect}"
    puts "D1_DELIVERIES_DELTA=#{ActionMailer::Base.deliveries.count - deliveries_before}"
    if (last_delivery = ActionMailer::Base.deliveries.last)
      puts "D1_EMAIL_TO=#{Array(last_delivery.to).join(',')}"
      puts "D1_EMAIL_SUBJECT=#{last_delivery.subject.inspect}"
    end

    raise ActiveRecord::Rollback
  end
  puts "D1_DIAGNOSTICO=FIM (transação revertida)"
rescue Exception => error # diagnóstico: capturar também o que não é StandardError
  puts "D1_EXCECAO_CLASSE=#{error.class.name}"
  puts "D1_EXCECAO_MENSAGEM=#{error.message}"
  Array(error.backtrace).first(20).each_with_index do |line, index|
    puts "D1_BACKTRACE[#{index}]=#{line}"
  end
end
