class ReportMailer < ApplicationMailer
  def report_ready(report)
    @report = report
    @user = report.user
    mail(to: @user.email, subject: 'Your Wine Report is Ready for Download!')
  end

  def report_failed(report, error_message)
    @report = report
    @user = report.user
    @error = error_message
    mail(to: @user.email, subject: 'Report Generation Failed')
  end
end
