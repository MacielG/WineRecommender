require 'rails_helper'

RSpec.describe GenerateRecommendationsJob, type: :job do
  describe '#perform' do
    let(:user) { create(:user) }
    
    before do
      create_list(:wine, 15)
    end

    it 'queues the job' do
      expect {
        GenerateRecommendationsJob.perform_later(user.id)
      }.to have_enqueued_job(GenerateRecommendationsJob)
    end

    it 'generates recommendations for user' do
      expect {
        GenerateRecommendationsJob.perform_now(user.id)
      }.to change(Recommendation, :count)
    end

    it 'sends email notification' do
      expect {
        GenerateRecommendationsJob.perform_now(user.id)
      }.to change { ActionMailer::Base.deliveries.count }.by(1)
    end

    it 'sends email to correct user' do
      GenerateRecommendationsJob.perform_now(user.id)
      
      expect(ActionMailer::Base.deliveries.last.to).to include(user.email)
    end

    context 'when user not found' do
      it 'raises RecordNotFound' do
        expect {
          GenerateRecommendationsJob.perform_now(9999)
        }.to raise_error(ActiveRecord::RecordNotFound)
      end
    end
  end
end
