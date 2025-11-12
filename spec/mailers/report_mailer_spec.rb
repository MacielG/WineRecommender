require "rails_helper"

RSpec.describe ReportMailer, type: :mailer do
  let(:user) { create(:user) }
  let(:report) { create(:report, user: user, report_type: 'pdf') }

  describe 'report_ready' do
    let(:mail) { ReportMailer.report_ready(report) }

    it 'renders the headers' do
      expect(mail.subject).to eq('Your Wine Report is Ready for Download!')
      expect(mail.to).to eq([user.email])
      expect(mail.from).to eq(['noreply@wine-recommender.com'])
    end

    it 'renders the body' do
      expect(mail.body.encoded).to match(user.name)
      expect(mail.body.encoded).to match('PDF')
    end

    it 'sets proper content type' do
      expect(mail.content_type).to include("text/html")
    end
  end

  describe 'report_failed' do
    let(:error_message) { "Database connection error" }
    let(:mail) { ReportMailer.report_failed(report, error_message) }

    it 'renders the headers' do
      expect(mail.subject).to eq('Report Generation Failed')
      expect(mail.to).to eq([user.email])
    end

    it 'includes error message' do
      expect(mail.body.encoded).to match(error_message)
    end

    it 'informs user about failure' do
      expect(mail.body.encoded).to match('failed')
    end
  end
end
