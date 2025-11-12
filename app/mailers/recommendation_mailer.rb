class RecommendationMailer < ApplicationMailer
  def recommendations_ready(user)
    @user = user
    @recommendations = user.recommendations.includes(:wine).top_scored.limit(10)
    mail(to: @user.email, subject: 'Your Wine Recommendations are Ready!')
  end
end
