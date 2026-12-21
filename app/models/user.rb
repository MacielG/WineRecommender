class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :wines, dependent: :destroy
  has_many :recommendations, dependent: :destroy
  has_many :reports, dependent: :destroy
  has_many :wine_routes, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :name, presence: true

  # `preferences` is a native jsonb column: it already reads and writes a
  # Hash (string keys), so the serialized `store` declaration is gone. The
  # accessors below keep the names it provided, as methods over the
  # column's native Hash.
  %i[grape_types regions max_price min_rating flavor_profile].each do |key|
    define_method(key) { preferences&.[](key.to_s) }
    define_method(:"#{key}=") do |value|
      self.preferences = (preferences || {}).merge(key.to_s => value)
    end
  end

  after_initialize :init_preferences

  def init_preferences
    self.preferences ||= {
      grape_types: [],
      regions: [],
      max_price: 200,
      min_rating: 3.0,
      flavor_profile: []
    }
  end

  # Geocode user location
  geocoded_by :location
  after_validation :geocode, if: :location_changed?

  def preferred_wines
    wines = Wine.where(grape_type: preferences['grape_types'])
      .where(region: preferences['regions'])
      .where('price <= ?', preferences['max_price'])
      .where('rating >= ?', preferences['min_rating'])

    wines.order(rating: :desc).limit(10)
  end

  def average_wine_rating
    wines.average(:rating).to_f.round(2)
  end
end
