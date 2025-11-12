class Recommendation < ApplicationRecord
  belongs_to :user
  belongs_to :wine

  validates :user_id, :wine_id, presence: true
  validates :user_id, uniqueness: { scope: :wine_id }
  validates :score, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }

  scope :recent, -> { order(created_at: :desc) }
  scope :top_scored, -> { order(score: :desc) }
  scope :by_user, ->(user) { where(user: user) }

  def self.generate_for_user(user)
    wines = Wine.all
    user_vector = user_preference_vector(user)

    recommendations = wines.map do |wine|
      score = calculate_similarity(user_vector, wine.to_vector)
      { wine: wine, score: score }
    end

    recommendations.sort_by { |r| -r[:score] }.first(10).each_with_index do |rec, index|
      find_or_create_by(user: user, wine: rec[:wine]) do |recommendation|
        recommendation.score = (rec[:score] * 100).round(2)
        recommendation.rank = index + 1
        recommendation.generated_at = Time.current
        recommendation.reason = generate_reason(user, rec[:wine])
      end
    end
  end

  private

  def self.user_preference_vector(user)
    prefs = user.preferences || {}
    [
      (prefs['max_price'].to_f / 500),
      (prefs['min_rating'].to_f / 5),
      0.5,
      0.5,
      0.5
    ]
  end

  def self.calculate_similarity(vec1, vec2)
    return 0 if vec1.empty? || vec2.empty?

    dot_product = vec1.zip(vec2).map { |a, b| a * b }.sum
    mag1 = Math.sqrt(vec1.map { |x| x ** 2 }.sum)
    mag2 = Math.sqrt(vec2.map { |x| x ** 2 }.sum)

    return 0 if mag1 == 0 || mag2 == 0
    dot_product / (mag1 * mag2)
  end

  def self.generate_reason(user, wine)
    prefs = user.preferences || {}
    reasons = []

    reasons << "Matches your preferred grape type" if prefs['grape_types']&.include?(wine.grape_type)
    reasons << "In your preferred region" if prefs['regions']&.include?(wine.region)
    reasons << "Within your price range" if wine.price <= prefs['max_price'].to_f
    reasons << "Highly rated wine" if wine.rating >= 4.0

    reasons.any? ? reasons.join(", ") : "Recommended based on your preferences"
  end
end
