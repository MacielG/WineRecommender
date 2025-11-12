class ReportsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_report, only: [:show, :destroy]

  def index
    @reports = current_user.reports.recent
    authorize Report
  end

  def create
    @report = current_user.reports.build(report_params)
    authorize @report

    if @report.save
      @report.generate_async
      redirect_to reports_path, notice: 'Report generation started. You will be notified when ready.'
    else
      redirect_to reports_path, alert: 'Failed to create report.'
    end
  end

  def show
    authorize @report

    case @report.report_type
    when 'pdf'
      send_data @report.export_as_pdf.render,
                filename: "wine_recommendations_#{@report.created_at.strftime('%Y%m%d')}.pdf",
                type: "application/pdf"
    when 'csv'
      send_data @report.export_as_csv,
                filename: "wine_recommendations_#{@report.created_at.strftime('%Y%m%d')}.csv",
                type: "text/csv"
    end
  end

  def destroy
    authorize @report
    @report.destroy
    redirect_to reports_url, notice: 'Report was successfully deleted.'
  end

  private

  def set_report
    @report = Report.find(params[:id])
  end

  def report_params
    params.require(:report).permit(:report_type, :description)
  end
end
