# Diagnóstico da Etapa 2 (Run #22) — resíduo F+G do WineRecommender.
#
# Executado pela harness (prova/run-prova.sh, passo 3a-ter) via
# `bundle exec rails runner` dentro do serviço prova, DEPOIS do
# db:prepare e ANTES da suíte. Diagnóstico puro: nenhum arquivo do app
# ou de spec é alterado, e os registros criados aqui nascem dentro de
# uma transação revertida no fim (o banco da suíte não é contaminado).
#
# O que ele faz:
#   1. Monta o cenário dos specs de job (FactoryBot: user + report do
#      tipo pdf + 5 recommendations desse user).
#   2. Roda o GenerateReportJob de verdade e registra o resultado
#      observável (status, file_path, e-mails entregues).
#   3. Repete o caminho PDF do perform FORA do rescue do job, fase a
#      fase — export_as_pdf, render, File.write, update(file_path,
#      status) e ReportMailer.report_ready — imprimindo classe,
#      mensagem e as primeiras linhas do backtrace de qualquer exceção.
#      É a exceção que o rescue do GenerateReportJob resgata e engole
#      (o status vira "failed", o file_path fica nil e o inventário do
#      RSpec nunca vê a causa).

def fg_escape(value)
  value.to_s.encode("UTF-8", invalid: :replace, undef: :replace, replace: "?")
rescue StandardError
  value.inspect
end

def fg_print_exception(phase, error)
  puts "FG_EXCECAO_FASE=#{phase}"
  puts "FG_EXCECAO_CLASSE=#{error.class.name}"
  puts "FG_EXCECAO_MENSAGEM=#{fg_escape(error.message)}"
  Array(error.backtrace).first(30).each_with_index do |line, index|
    puts "FG_BACKTRACE[#{index}]=#{line}"
  end
end

def fg_phase(phase)
  puts "FG_FASE=#{phase}:INICIO"
  value = yield
  puts "FG_FASE=#{phase}:OK"
  value
rescue Exception => error # diagnóstico: capturar também o que não é StandardError
  fg_print_exception(phase, error)
  nil
end

puts "FG_DIAGNOSTICO=INICIO"
begin
  unless defined?(FactoryBot)
    raise "FactoryBot não está carregado neste rails runner"
  end

  ActionMailer::Base.deliveries.clear

  ActiveRecord::Base.transaction do
    user = FactoryBot.create(:user)
    report = FactoryBot.create(:report, user: user, report_type: "pdf")
    FactoryBot.create_list(:recommendation, 5, user: user)

    puts "FG_CENARIO=user_id=#{user.id} report_id=#{report.id} report_type=#{report.report_type} recommendations=#{report.recommendations_data.count}"
    report.recommendations_data.each_with_index do |rec, index|
      wine = rec.wine
      puts "FG_REC[#{index}]=wine_id=#{wine.id} name=#{wine.name.inspect} grape_type=#{wine.grape_type.inspect} region=#{wine.region.inspect} price=#{wine.price} rating=#{wine.rating} score=#{rec.score} reason=#{rec.reason.inspect}"
    end

    deliveries_before = ActionMailer::Base.deliveries.count
    fg_phase("JOB_PERFORM_COMPLETO") do
      GenerateReportJob.new.perform(report.id)
      true
    end
    report.reload
    puts "FG_JOB_RESULTADO=status=#{report.status} file_path=#{report.file_path.inspect} deliveries_delta=#{ActionMailer::Base.deliveries.count - deliveries_before}"
    if (last_delivery = ActionMailer::Base.deliveries.last)
      puts "FG_JOB_ULTIMO_EMAIL=to=#{Array(last_delivery.to).join(',')} subject=#{last_delivery.subject.inspect}"
    end

    # Segunda passada: o mesmo caminho do perform, sem o rescue do job.
    report.update!(status: :pending, file_path: nil)
    ActionMailer::Base.deliveries.clear

    pdf_document = fg_phase("EXPORT_AS_PDF") { report.export_as_pdf }
    if pdf_document
      puts "FG_EXPORT_CLASSE=#{pdf_document.class.name}"
      rendered = fg_phase("RENDER") { pdf_document.render }
      if rendered
        puts "FG_RENDER_BYTES=#{rendered.bytesize} encoding=#{rendered.encoding} prefixo=#{rendered.byteslice(0, 8).inspect}"
        filename = "recommendations_#{report.created_at.strftime('%Y%m%d')}.pdf"
        path = Rails.root.join("tmp", filename)
        written = fg_phase("FILE_WRITE") { File.write(path, rendered) }
        if written
          puts "FG_FILE_WRITE_BYTES=#{written} path=#{path}"
          updated = fg_phase("UPDATE_FILE_PATH_STATUS") { report.update!(file_path: filename, status: :completed) }
          if updated
            report.reload
            puts "FG_UPDATE_RESULTADO=status=#{report.status} file_path=#{report.file_path.inspect}"
            fg_phase("MAILER_REPORT_READY") { ReportMailer.report_ready(report).deliver_now }
            puts "FG_MAILER_DELIVERIES=#{ActionMailer::Base.deliveries.count}"
          end
        end
      end
    end

    raise ActiveRecord::Rollback
  end
  puts "FG_DIAGNOSTICO=FIM (transação revertida)"
rescue Exception => error # diagnóstico externo: mesma régua de captura
  fg_print_exception("DIAGNOSTICO_EXTERNO", error)
end
