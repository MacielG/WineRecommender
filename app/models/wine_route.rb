class WineRoute < ApplicationRecord
  belongs_to :user

  validates :user_id, presence: true
  validates :name, presence: true, uniqueness: { scope: :user_id }

  scope :recent, -> { order(created_at: :desc) }

  def self.optimize_route_for_recommendations(user, max_distance = 100)
    recommendations = user.recommendations.includes(:wine).top_scored.limit(5)
    
    return nil if recommendations.empty?

    # Get user location
    user_location = [user.latitude, user.longitude]
    return nil if user_location.any?(&:nil?)

    # Find wineries near user location that have recommended wines
    wineries = Winery.nearby(user.latitude, user.longitude, max_distance)
    return nil if wineries.empty?

    # Calculate route using simple nearest neighbor algorithm
    waypoints = calculate_optimal_waypoints(user_location, wineries)
    
    total_distance = calculate_total_distance(waypoints)
    
    {
      waypoints: waypoints,
      total_distance: total_distance,
      total_duration: (total_distance / 40).round(2) # Assume 40 km/h average speed
    }
  end

  private

  def self.calculate_optimal_waypoints(start_location, wineries)
    waypoints = [start_location]
    remaining = wineries.to_a.dup
    current = start_location

    while remaining.any?
      nearest = remaining.min_by do |winery|
        Geocoder::Calculations.distance_between(current, [winery.latitude, winery.longitude])
      end

      waypoints << [nearest.latitude, nearest.longitude]
      current = [nearest.latitude, nearest.longitude]
      remaining.delete(nearest)
    end

    waypoints << start_location # Return to start
    waypoints
  end

  def self.calculate_total_distance(waypoints)
    distance = 0
    waypoints.each_with_index do |point, index|
      break if index >= waypoints.length - 1
      distance += Geocoder::Calculations.distance_between(point, waypoints[index + 1])
    end
    distance.round(2)
  end
end
