require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Settings specified here will take precedence over those in config/application.rb.

  # Code is not reloaded between requests.
  config.cache_classes = true

  # Eager load code on boot. This eager loads most of Rails and
  # your application in memory, allowing both threaded web servers
  # and those relying on copy on write to perform well.
  # Rake tasks automatically ignore this option for performance.
  config.eager_load = true

  # Full error reports are disabled and caching is turned on.
  config.consider_all_requests_local       = false
  config.action_controller.perform_caching = true

  # Ensures that a master key has been made available
  # in either ENV["RAILS_MASTER_KEY"]
  # or in config/master.key. This key is used to decrypt
  # credentials encrypted with `rails credentials:edit`.
  # config.require_master_key = true

  # Disable serving static files from the `/public` folder by default since
  # Apache or NGINX already handles this.
  config.public_file_server.enabled = ENV["RAILS_SERVE_STATIC_FILES"].present?

  # Compress CSS using a preprocessor.
  # config.assets.css_compressor = :sass

  # Do not fallback to assets pipeline if a precompiled asset is missed.
  config.assets.compile = false

  # Enable serving of images, stylesheets, and JavaScripts from an asset server.
  # config.asset_host = "http://assets.example.com"

  # Specifies the header that your server uses for sending files.
  # config.action_dispatch.x_sendfile_header = "X-Sendfile" # for Apache
  # config.action_dispatch.x_sendfile_header = "X-Accel-Redirect" # for NGINX

  # Store uploaded files on the local file system (see config/storage.yml for options).
  config.active_storage.service = :amazon

  # Mount Action Cable outside the main process or domain.
  # config.action_cable.mount_path = nil
  # config.action_cable.url = "wss://example.com/cable"
  # config.action_cable.allowed_request_origins = [ "example.com", /example\..*/ ]

  # Force all access to the app over SSL, use Strict-Transport-Security, and use secure cookies.
  config.force_ssl = true
  config.ssl_options = {
    redirect: { status: 308 },
    hsts: { expires_in: 31536000, preload: true }
  }

  # On Render, the service's public hostname arrives in
  # RENDER_EXTERNAL_HOSTNAME; allow it explicitly (the public demo
  # answers on its own address only).
  config.hosts << ENV["RENDER_EXTERNAL_HOSTNAME"] if ENV["RENDER_EXTERNAL_HOSTNAME"].present?

  # Include generic and useful information about system operation, but avoid logging too much
  # information to avoid performance problems.
  config.log_level = :info

  # Prepend all log lines with the following tags.
  config.log_tags = [ :request_id ]

  # Use a different cache store in production.
  # config.cache_store = :mem_cache_store
  config.cache_store = :redis_cache_store, {
    url: ENV.fetch("REDIS_URL", "redis://localhost:6379/1"),
    namespace: "wine_recommender"
  }

  # Use a real queuing backend for Active Job (and separate queues per environment).
  # config.active_job.queue_adapter     = :resque
  # config.active_job.queue_name_prefix = "wine_recommender_production"

  # Configure Active Job for Sidekiq in production
  config.active_job.queue_adapter = :sidekiq

  config.action_mailer.raise_delivery_errors = true
  config.action_mailer.perform_caching = false

  # Set host to send emails
  config.action_mailer.default_url_options = {
    host: ENV.fetch("MAILER_HOST", "wine-recommender.com"),
    protocol: ENV.fetch("MAILER_PROTOCOL", "https")
  }

  # Email delivery: with RESEND_API_KEY present (the public demo on
  # Render, whose free tier blocks outbound SMTP ports), deliver through
  # the Resend HTTPS API (see lib/resend_delivery.rb); otherwise keep the
  # SMTP settings below, exactly as before.
  #
  # The API key does NOT travel through config.action_mailer.resend_settings:
  # the ActionMailer railtie applies config.action_mailer options inside
  # on_load(:action_mailer), which fires when the app initializer first
  # references ActionMailer::Base — BEFORE the add_delivery_method call on
  # that same line runs (add_delivery_method is what defines the
  # resend_settings= accessor). With a resend_settings line here, the
  # production boot died with "NoMethodError: undefined method
  # 'resend_settings='" (measured on Render, deploy
  # dep-dclk5tgae00c73a82u40, 23/12/2026). ResendDelivery reads the key
  # straight from ENV["RESEND_API_KEY"] when the settings do not carry
  # one (lib/resend_delivery.rb) — the settings line was redundant by
  # design, so it is gone.
  if ENV["RESEND_API_KEY"].present?
    config.action_mailer.delivery_method = :resend
  else
    config.action_mailer.delivery_method = :smtp
    config.action_mailer.smtp_settings = {
      address: ENV.fetch("SMTP_ADDRESS", "smtp.gmail.com"),
      port: ENV.fetch("SMTP_PORT", "587").to_i,
      domain: ENV.fetch("SMTP_DOMAIN", "wine-recommender.com"),
      user_name: ENV.fetch("SMTP_USERNAME", ""),
      password: ENV.fetch("SMTP_PASSWORD", ""),
      authentication: "plain",
      enable_starttls_auto: true,
      open_timeout: 5,
      read_timeout: 5
    }
  end

  # Ignore bad email addresses and do not raise email delivery errors.
  # Set this to true and configure the email server for immediate delivery to raise delivery errors.
  # config.action_mailer.raise_delivery_errors = false

  # Enable locale fallbacks for I18n (makes lookups for any locale fall back to
  # the I18n.default_locale when a translation cannot be found).
  config.i18n.fallbacks = [I18n.default_locale]

  # Don't log any deprecations.
  config.active_support.report_deprecations = false

  # Use default logging formatter so that PID and timestamp are not suppressed.
  config.log_formatter = ::Logger::Formatter.new

  # Use a different logger for distributed setups.
  # require "syslog/logger"
  # config.logger = ActiveSupport::TaggedLogging.new(Syslog::Logger.new 'app-name')

  if ENV["RAILS_LOG_TO_STDOUT"].present?
    # The formatter MUST be on the logger BEFORE the TaggedLogging wrap:
    # TaggedLogging.new clones the logger and extends the formatter it
    # finds at that moment (activesupport 7.1.6, tagged_logging.rb), and
    # TaggedLogging#tagged delegates to formatter.tagged. The old order
    # wrapped first and then replaced the formatter with
    # config.log_formatter (a plain ::Logger::Formatter, line 138, never
    # extended), so the logger answered to :tagged while its formatter
    # did not — and every request that reached Rails::Rack::Logger died
    # with "NoMethodError: undefined method 'tagged' for an instance of
    # Logger::Formatter". Measured on Render (deploy
    # dep-dclku9bl550s73ckb0t0, 23/12/2026): the app's Dockerfile sets
    # RAILS_LOG_TO_STDOUT=true, Puma booted and listened, but the
    # internal health check never got a successful response. This is
    # the canonical order of the 7.1.6 app template (Logger.new(STDOUT)
    # .tap { |l| l.formatter = ... } .then { |l| TaggedLogging.new(l) }).
    logger           = ActiveSupport::Logger.new(STDOUT)
    logger.formatter = config.log_formatter
    config.logger    = ActiveSupport::TaggedLogging.new(logger)
  end

  # Do not dump schema after migrations.
  config.active_record.dump_schema_after_migration = false

  # Raise error on page load if there are pending migrations.
  config.active_record.migration_error = :page_load

  # Highlight code that triggered database queries in logs.
  config.active_record.verbose_query_logs = false

  # Security headers
  config.action_dispatch.default_headers = {
    'X-Frame-Options' => 'SAMEORIGIN',
    'X-Content-Type-Options' => 'nosniff',
    'X-XSS-Protection' => '1; mode=block'
  }

  # Compress all assets (including minification of CSS and JavaScripts)
  config.assets.js_compressor = Uglifier.new(harmony: true) if defined?(Uglifier)
end
