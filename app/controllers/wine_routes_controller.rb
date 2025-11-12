class WineRoutesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_wine_route, only: [:show, :destroy]

  def index
    @wine_routes = current_user.wine_routes.recent
  end

  def create
    route_data = WineRoute.optimize_route_for_recommendations(current_user)
    
    if route_data
      @wine_route = current_user.wine_routes.build(
        name: "Route #{Time.current.strftime('%Y-%m-%d %H:%M')}",
        total_distance: route_data[:total_distance],
        total_duration: route_data[:total_duration],
        waypoints: route_data[:waypoints]
      )
      
      if @wine_route.save
        redirect_to @wine_route, notice: 'Route optimized successfully.'
      else
        redirect_to wine_routes_path, alert: 'Failed to create route.'
      end
    else
      redirect_to wine_routes_path, alert: 'Could not optimize route. Please set your location and ensure you have recommendations.'
    end
  end

  def show
  end

  def destroy
    @wine_route.destroy
    redirect_to wine_routes_url, notice: 'Route was successfully deleted.'
  end

  private

  def set_wine_route
    @wine_route = WineRoute.find(params[:id])
  end
end
