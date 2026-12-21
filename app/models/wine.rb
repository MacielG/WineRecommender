class Wine < ApplicationRecord
  belongs_to :user, optional: true
  has_many :recommendations, dependent: :destroy

  validates :name, presence: true, uniqueness: { scope: :vintage_year }
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }

  # `chemical_composition` is a native jsonb column: it already reads and
  # writes a Hash (string keys), so the serialized `store` declaration is
  # gone. The accessors below keep the names it provided, as methods over
  # the column's native Hash.
  %i[alcohol acidity tannins residual_sugar].each do |key|
    define_method(key) { chemical_composition&.[](key.to_s) }
    define_method(:"#{key}=") do |value|
      self.chemical_composition = (chemical_composition || {}).merge(key.to_s => value)
    end
  end

  GRAPE_TYPES = [
    "Cabernet Sauvignon", "Merlot", "Pinot Noir", "Syrah",
    "Chardonnay", "Sauvignon Blanc", "Riesling", "Pinot Grigio",
    "Cabernet Franc", "Petit Verdot", "Grenache", "Tempranillo"
  ].freeze

  REGIONS = [
    "Bordeaux", "Burgundy", "Loire Valley", "Rhône Valley",
    "Alsace", "Champagne", "Napa Valley", "Sonoma",
    "Central Coast", "Oregon", "Washington", "Barossa Valley",
    "Tuscany", "Piedmont", "La Rioja", "Ribera del Duero",
    "Douro Valley", "Mosel", "Barossa", "Margaret River"
  ].freeze

  scope :by_price_range, ->(min, max) { where(price: min..max) }
  scope :by_rating, ->(min) { where("rating >= ?", min) }
  scope :by_grape_type, ->(grape) { where(grape_type: grape) }
  scope :by_region, ->(region) { where(region: region) }
  scope :recent, -> { order(created_at: :desc) }
  scope :top_rated, -> { order(rating: :desc) }

  def to_vector
    [
      price.to_f / 500,
      rating.to_f / 5,
      (chemical_composition['alcohol'].to_f / 15),
      (chemical_composition['acidity'].to_f / 10),
      (chemical_composition['tannins'].to_f / 10)
    ]
  end

  def self.search(query)
    where("name ILIKE ? OR grape_type ILIKE ? OR region ILIKE ?", 
          "%#{query}%", "%#{query}%", "%#{query}%")
  end
end
