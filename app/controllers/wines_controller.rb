class WinesController < ApplicationController
  before_action :set_wine, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!, except: [:index, :show]

  def index
    @wines = Wine.all
    @wines = @wines.by_grape_type(params[:grape_type]) if params[:grape_type].present?
    @wines = @wines.by_region(params[:region]) if params[:region].present?
    @wines = @wines.by_price_range(params[:min_price] || 0, params[:max_price] || 1000) if params[:min_price].present? || params[:max_price].present?
    @wines = @wines.search(params[:query]) if params[:query].present?
    @wines = @wines.page(params[:page]).per(20)

    @grape_types = Wine::GRAPE_TYPES
    @regions = Wine::REGIONS
  end

  def show
  end

  def new
    @wine = current_user.wines.build
    authorize @wine
  end

  def create
    @wine = current_user.wines.build(wine_params)
    authorize @wine

    if @wine.save
      redirect_to @wine, notice: 'Wine was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @wine
  end

  def update
    authorize @wine
    if @wine.update(wine_params)
      redirect_to @wine, notice: 'Wine was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @wine
    @wine.destroy
    redirect_to wines_url, notice: 'Wine was successfully destroyed.'
  end

  private

  def set_wine
    @wine = Wine.find(params[:id])
  end

  def wine_params
    params.require(:wine).permit(
      :name, :grape_type, :region, :country, :price, :rating, :review_count,
      :description, :vintage_year, :producer, :image_url,
      chemical_composition: [:alcohol, :acidity, :tannins, :residual_sugar],
      flavor_notes: []
    )
  end
end
