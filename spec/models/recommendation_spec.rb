require 'rails_helper'

RSpec.describe Recommendation, type: :model do
  describe 'validations' do
    let(:user) { create(:user) }
    let(:wine) { create(:wine) }

    it { should validate_presence_of(:user_id) }
    it { should validate_presence_of(:wine_id) }

    it 'validates uniqueness of user_id scoped to wine_id' do
      create(:recommendation, user: user, wine: wine)
      duplicate = build(:recommendation, user: user, wine: wine)
      expect(duplicate).not_to be_valid
    end
  end

  describe 'associations' do
    it { should belong_to(:user) }
    it { should belong_to(:wine) }
  end

  describe '.generate_for_user' do
    let(:user) { create(:user) }
    let!(:wines) { create_list(:wine, 15) }

    it 'generates recommendations for user' do
      expect {
        Recommendation.generate_for_user(user)
      }.to change(Recommendation, :count)
    end

    it 'creates at most 10 recommendations' do
      Recommendation.generate_for_user(user)
      expect(user.recommendations.count).to be <= 10
    end

    it 'assigns rank to recommendations' do
      Recommendation.generate_for_user(user)
      recommendations = user.recommendations.order(rank: :asc)
      
      recommendations.each_with_index do |rec, index|
        expect(rec.rank).to eq(index + 1)
      end
    end
  end

  describe '.calculate_similarity' do
    it 'calculates cosine similarity between vectors' do
      vec1 = [1, 0, 0]
      vec2 = [1, 0, 0]
      similarity = Recommendation.calculate_similarity(vec1, vec2)
      expect(similarity).to be_between(0.99, 1.0)
    end

    it 'returns 0 for orthogonal vectors' do
      vec1 = [1, 0, 0]
      vec2 = [0, 1, 0]
      similarity = Recommendation.calculate_similarity(vec1, vec2)
      expect(similarity).to eq(0)
    end
  end
end
