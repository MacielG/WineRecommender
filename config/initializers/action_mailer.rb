Rails.application.configure do
  if Rails.env.production?
    config.action_mailer.smtp_settings = {
      address: ENV.fetch("SMTP_ADDRESS", "smtp.gmail.com"),
      port: ENV.fetch("SMTP_PORT", 587).to_i,
      domain: ENV.fetch("SMTP_DOMAIN", "wine-recommender.com"),
      user_name: ENV.fetch("SMTP_USERNAME", ""),
      password: ENV.fetch("SMTP_PASSWORD", ""),
      authentication: "plain",
      enable_starttls_auto: true
    }
    config.action_mailer.perform_deliveries = true
  elsif Rails.env.development?
    config.action_mailer.delivery_method = :letter_opener
    config.action_mailer.perform_deliveries = true
  else
    config.action_mailer.delivery_method = :test
  end

  config.action_mailer.default_url_options = { 
    host: ENV.fetch("MAILER_HOST", ENV.fetch("RENDER_EXTERNAL_HOSTNAME", "localhost:3000")),
    protocol: ENV.fetch("MAILER_PROTOCOL", "http")
  }
end
