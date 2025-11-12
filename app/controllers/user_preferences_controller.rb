class UserPreferencesController < ApplicationController
  before_action :authenticate_user!

  def edit
    @user = current_user
    @grape_types = Wine::GRAPE_TYPES
    @regions = Wine::REGIONS
  end

  def update
    @user = current_user
    
    if @user.update(user_preferences_params)
      redirect_to root_path, notice: 'Preferences updated successfully.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_preferences_params
    params.require(:user).permit(
      :name, :location,
      preferences: [:grape_types, :regions, :max_price, :min_rating, :flavor_profile]
    )
  end
end
