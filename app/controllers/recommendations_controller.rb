class RecommendationsController < ApplicationController
  before_action :authenticate_user!

  def index
    @recommendations = current_user.recommendations.includes(:wine).top_scored
    @average_score = @recommendations.average(:score)&.round(2)
    authorize Recommendation
  end

  def create
    authorize Recommendation
    
    # Generate recommendations asynchronously
    GenerateRecommendationsJob.perform_later(current_user.id)
    
    redirect_to recommendations_path, notice: 'Recommendations are being generated. You will receive an email notification when ready.'
  end
end
