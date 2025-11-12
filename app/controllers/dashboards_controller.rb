class DashboardsController < ApplicationController
  def index
    if user_signed_in?
      @recommendations = current_user.recommendations.includes(:wine).top_scored.limit(10)
      @recent_wines = current_user.wines.recent.limit(5) if current_user.wines.any?
      @total_wines_explored = current_user.recommendations.count
      @average_rating = current_user.average_wine_rating
      @grape_type_data = build_grape_type_chart_data
      @price_range_data = build_price_range_chart_data
      @region_data = build_region_chart_data
    end
  end

  private

  def build_grape_type_chart_data
    current_user.recommendations.includes(:wine)
      .group_by { |rec| rec.wine.grape_type }
      .transform_values(&:count)
  end

  def build_price_range_chart_data
    ranges = { 
      "Under $20" => 0, 
      "$20-50" => 0, 
      "$50-100" => 0, 
      "Over $100" => 0 
    }
    
    current_user.recommendations.includes(:wine).each do |rec|
      price = rec.wine.price
      case price
      when 0...20
        ranges["Under $20"] += 1
      when 20...50
        ranges["$20-50"] += 1
      when 50...100
        ranges["$50-100"] += 1
      else
        ranges["Over $100"] += 1
      end
    end
    
    ranges
  end

  def build_region_chart_data
    current_user.recommendations.includes(:wine)
      .group_by { |rec| rec.wine.region }
      .transform_values(&:count)
  end
end
