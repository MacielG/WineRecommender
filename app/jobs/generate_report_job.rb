class GenerateReportJob
  include Sidekiq::Job

  def perform(report_id)
    report = Report.find(report_id)
    report.update(status: :processing)

    begin
      case report.report_type
      when 'pdf'
        pdf_content = report.export_as_pdf
        filename = "recommendations_#{report.created_at.strftime('%Y%m%d')}.pdf"
        File.binwrite(Rails.root.join('tmp', filename), pdf_content.render)
        report.update(file_path: filename, status: :completed)
      when 'csv'
        csv_content = report.export_as_csv
        filename = "recommendations_#{report.created_at.strftime('%Y%m%d')}.csv"
        File.write(Rails.root.join('tmp', filename), csv_content)
        report.update(file_path: filename, status: :completed)
      end

      ReportMailer.report_ready(report).deliver_now
    rescue => e
      report.update(status: :failed)
      ReportMailer.report_failed(report, e.message).deliver_now
    end
  end
end
