class Winery < ApplicationRecord
  validates :name, presence: true, uniqueness: true

  geocoded_by :address
  after_validation :geocode, if: :address_changed?

  scope :by_region, ->(region) { where(region: region) }
  scope :nearby, ->(latitude, longitude, distance = 50) do
    where("(3959 * acos(cos(radians(#{latitude})) * cos(radians(latitude)) * 
           cos(radians(longitude) - radians(#{longitude})) + 
           sin(radians(#{latitude})) * sin(radians(latitude)))) <= #{distance}")
  end

  def self.search(query)
    where("name ILIKE ? OR region ILIKE ? OR country ILIKE ?", 
          "%#{query}%", "%#{query}%", "%#{query}%")
  end

  def distance_to(lat, lon)
    Geocoder::Calculations.distance_between([latitude, longitude], [lat, lon])
  end
end
