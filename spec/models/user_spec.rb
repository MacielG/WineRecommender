require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    subject { create(:user) }

    it { should validate_presence_of(:email) }
    it { should validate_presence_of(:name) }
    it { should validate_uniqueness_of(:email).case_insensitive }
  end

  describe 'associations' do
    it { should have_many(:wines) }
    it { should have_many(:recommendations) }
    it { should have_many(:reports) }
    it { should have_many(:wine_routes) }
  end

  describe '#init_preferences' do
    it 'initializes preferences with default values' do
      user = User.new
      expect(user.preferences).to include(
        'grape_types' => [],
        'regions' => [],
        'max_price' => 200,
        'min_rating' => 3.0,
        'flavor_profile' => []
      )
    end
  end

  describe '#preferred_wines' do
    let(:user) { create(:user) }

    before do
      user.update(preferences: {
        grape_types: ["Cabernet Sauvignon"],
        regions: ["Bordeaux"],
        max_price: 100,
        min_rating: 4.0,
        flavor_profile: []
      })

      create(:wine, grape_type: "Cabernet Sauvignon", region: "Bordeaux", price: 80, rating: 4.5)
      create(:wine, grape_type: "Merlot", region: "Bordeaux", price: 80, rating: 4.5)
      create(:wine, grape_type: "Cabernet Sauvignon", region: "Napa Valley", price: 150, rating: 4.5)
    end

    it 'returns wines matching user preferences' do
      wines = user.preferred_wines
      expect(wines.count).to be >= 1
      expect(wines.first.grape_type).to eq("Cabernet Sauvignon")
      expect(wines.first.region).to eq("Bordeaux")
    end
  end

  describe '#average_wine_rating' do
    let(:user) { create(:user) }

    it 'calculates average rating of user wines' do
      create(:wine, user: user, rating: 4.0)
      create(:wine, user: user, rating: 4.5)
      create(:wine, user: user, rating: 5.0)

      expect(user.average_wine_rating).to eq(4.5)
    end

    it 'returns 0 for user with no wines' do
      expect(user.average_wine_rating).to eq(0.0)
    end
  end
end
