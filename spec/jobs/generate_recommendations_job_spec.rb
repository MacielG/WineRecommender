require 'rails_helper'
require 'sidekiq/testing'

RSpec.describe GenerateRecommendationsJob, type: :job do
  describe '#perform' do
    let(:user) { create(:user) }

    before do
      Sidekiq::Testing.fake!
      GenerateRecommendationsJob.clear
      create_list(:wine, 15)
    end

    it 'queues the job' do
      expect {
        GenerateRecommendationsJob.perform_async(user.id)
      }.to change(GenerateRecommendationsJob.jobs, :size).by(1)

      expect(GenerateRecommendationsJob.jobs.last['args']).to eq([user.id])
    end

    it 'generates recommendations for user' do
      expect {
        GenerateRecommendationsJob.new.perform(user.id)
      }.to change(Recommendation, :count)
    end

    it 'sends email notification' do
      expect {
        GenerateRecommendationsJob.new.perform(user.id)
      }.to change { ActionMailer::Base.deliveries.count }.by(1)
    end

    it 'sends email to correct user' do
      GenerateRecommendationsJob.new.perform(user.id)

      expect(ActionMailer::Base.deliveries.last.to).to include(user.email)
    end

    context 'when user not found' do
      it 'raises RecordNotFound' do
        expect {
          GenerateRecommendationsJob.new.perform(9999)
        }.to raise_error(ActiveRecord::RecordNotFound)
      end
    end
  end
end
