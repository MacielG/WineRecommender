class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("MAILER_FROM", "noreply@wine-recommender.com")
  layout "mailer"
end
