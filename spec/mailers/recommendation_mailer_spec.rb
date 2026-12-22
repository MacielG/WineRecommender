require "rails_helper"

RSpec.describe RecommendationMailer, type: :mailer do
  let(:user) { create(:user, name: "Ana O'Brien") }
  let(:wines) { create_list(:wine, 3) }
  
  before do
    wines.each do |wine|
      create(:recommendation, user: user, wine: wine)
    end
  end

  describe 'recommendations_ready' do
    let(:mail) { RecommendationMailer.recommendations_ready(user) }

    it 'renders the headers' do
      expect(mail.subject).to eq('Your Wine Recommendations are Ready!')
      expect(mail.to).to eq([user.email])
      expect(mail.from).to eq(['noreply@wine-recommender.com'])
    end

    it 'renders the body' do
      expect(mail.body.encoded).to include(CGI.escapeHTML(user.name))
    end

    it 'includes recommendations' do
      expect(mail.body.encoded).to include('wine')
    end

    it 'sets proper content type' do
      expect(mail.content_type).to include("text/html")
    end
  end
end
