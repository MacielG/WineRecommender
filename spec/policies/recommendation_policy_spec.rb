require 'rails_helper'

RSpec.describe RecommendationPolicy do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }
  let(:wine) { create(:wine) }
  let(:recommendation) { create(:recommendation, user: user, wine: wine) }
  let(:other_recommendation) { create(:recommendation, user: other_user, wine: wine) }

  subject { described_class }

  describe 'permissions' do
    permissions :index? do
      it 'allows authenticated users to view recommendations' do
        expect(subject).to permit(user, Recommendation)
      end

      it 'denies unauthenticated users' do
        expect(subject).not_to permit(nil, Recommendation)
      end
    end

    permissions :show? do
      it 'allows user to view own recommendations' do
        expect(subject).to permit(user, recommendation)
      end

      it 'denies viewing other user recommendations' do
        expect(subject).not_to permit(other_user, recommendation)
      end

      it 'denies unauthenticated users' do
        expect(subject).not_to permit(nil, recommendation)
      end
    end

    permissions :create? do
      it 'allows authenticated users to create recommendations' do
        expect(subject).to permit(user, Recommendation.new)
      end

      it 'denies unauthenticated users' do
        expect(subject).not_to permit(nil, Recommendation.new)
      end
    end
  end
end
