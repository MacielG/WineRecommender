class WineriesController < ApplicationController
  def index
    @wineries = Winery.all
    @wineries = @wineries.by_region(params[:region]) if params[:region].present?
    @wineries = @wineries.search(params[:query]) if params[:query].present?
    @wineries = @wineries.page(params[:page]).per(20)
  end

  def show
    @winery = Winery.find(params[:id])
  end
end
