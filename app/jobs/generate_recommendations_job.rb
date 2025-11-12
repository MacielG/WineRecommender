class GenerateRecommendationsJob
  include Sidekiq::Job

  def perform(user_id)
    user = User.find(user_id)
    Recommendation.generate_for_user(user)
    
    # Send email notification
    RecommendationMailer.recommendations_ready(user).deliver_now
  end
end
