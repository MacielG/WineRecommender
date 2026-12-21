require 'rails_helper'
require 'sidekiq/testing'

RSpec.describe GenerateReportJob, type: :job do
  describe '#perform' do
    let(:user) { create(:user) }
    let(:report) { create(:report, user: user, report_type: 'pdf') }

    before do
      Sidekiq::Testing.fake!
      GenerateReportJob.clear
      create_list(:recommendation, 5, user: user)
    end

    it 'queues the job' do
      expect {
        GenerateReportJob.perform_async(report.id)
      }.to change(GenerateReportJob.jobs, :size).by(1)

      expect(GenerateReportJob.jobs.last['args']).to eq([report.id])
    end

    it 'updates report status to processing' do
      expect {
        GenerateReportJob.new.perform(report.id)
      }.to change { report.reload.status }.to('completed')
    end

    it 'sends email notification on success' do
      expect {
        GenerateReportJob.new.perform(report.id)
      }.to change { ActionMailer::Base.deliveries.count }.by(1)
    end

    it 'sends email to correct user' do
      GenerateReportJob.new.perform(report.id)

      expect(ActionMailer::Base.deliveries.last.to).to include(user.email)
    end

    context 'when report type is CSV' do
      let(:csv_report) { create(:report, user: user, report_type: 'csv') }

      it 'generates CSV file' do
        expect {
          GenerateReportJob.new.perform(csv_report.id)
        }.to change { csv_report.reload.file_path }.from(nil)
      end
    end

    context 'when report type is PDF' do
      it 'generates PDF file' do
        expect {
          GenerateReportJob.new.perform(report.id)
        }.to change { report.reload.file_path }.from(nil)
      end
    end

    context 'when job fails' do
      it 'updates report status to failed' do
        allow_any_instance_of(Report).to receive(:export_as_pdf).and_raise(StandardError)

        expect {
          GenerateReportJob.new.perform(report.id)
        }.to change { report.reload.status }.to('failed')
      end

      it 'sends error email' do
        allow_any_instance_of(Report).to receive(:export_as_pdf).and_raise(StandardError.new("Test error"))

        expect {
          GenerateReportJob.new.perform(report.id)
        }.to change { ActionMailer::Base.deliveries.count }.by(1)
      end
    end

    context 'when report not found' do
      it 'raises RecordNotFound' do
        expect {
          GenerateReportJob.new.perform(9999)
        }.to raise_error(ActiveRecord::RecordNotFound)
      end
    end
  end
end
