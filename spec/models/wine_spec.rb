require 'rails_helper'

RSpec.describe Wine, type: :model do
  describe 'validations' do
    it { should validate_presence_of(:name) }
    it { should validate_numericality_of(:price).is_greater_than_or_equal_to(0) }
    it { should validate_numericality_of(:rating).is_greater_than_or_equal_to(0).is_less_than_or_equal_to(5) }
  end

  describe 'associations' do
    it { should have_many(:recommendations) }
  end

  describe '.by_price_range' do
    before do
      create(:wine, price: 15)
      create(:wine, price: 50)
      create(:wine, price: 100)
    end

    it 'returns wines within price range' do
      wines = Wine.by_price_range(40, 80)
      expect(wines.count).to eq(1)
      expect(wines.first.price).to eq(50)
    end
  end

  describe '.by_grape_type' do
    before do
      create(:wine, grape_type: "Cabernet Sauvignon")
      create(:wine, grape_type: "Merlot")
    end

    it 'returns wines by grape type' do
      wines = Wine.by_grape_type("Cabernet Sauvignon")
      expect(wines.count).to eq(1)
      expect(wines.first.grape_type).to eq("Cabernet Sauvignon")
    end
  end

  describe '#to_vector' do
    it 'converts wine attributes to vector' do
      wine = create(:wine, price: 100, rating: 4.0, 
                           chemical_composition: {
                             alcohol: 13.0,
                             acidity: 5.0,
                             tannins: 300
                           })
      vector = wine.to_vector
      expect(vector).to be_an(Array)
      expect(vector.length).to eq(5)
    end
  end

  describe '.search' do
    before do
      create(:wine, name: "Château Margaux", grape_type: "Cabernet", region: "Bordeaux")
      create(:wine, name: "Opus One", grape_type: "Cabernet", region: "Napa Valley")
    end

    it 'searches by name' do
      wines = Wine.search("Château")
      expect(wines.count).to eq(1)
      expect(wines.first.name).to include("Château")
    end

    it 'searches by region' do
      wines = Wine.search("Bordeaux")
      expect(wines.count).to eq(1)
      expect(wines.first.region).to include("Bordeaux")
    end
  end
end
