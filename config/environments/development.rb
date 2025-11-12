require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Settings specified here will take precedence over those in config/application.rb.

  # In the development environment your application's code is reloaded any time
  # it changes. This slows down response time but is perfect for development
  # since you don't have to restart the web server when you make code changes.
  config.cache_classes = false

  # Do not eager load code on boot.
  config.eager_load = false

  # Show full error reports and disable caching.
  config.consider_all_requests_local       = true
  config.action_controller.perform_caching = false

  # Store uploaded files on the local file system (see config/storage.yml for options).
  config.active_storage.service = :local

  # Print debug information about asset requests.
  config.assets.debug = true

  # Annotate rendered view with file names.
  config.assets.unknown_asset_fallback = false

  # Raise exception on mass assignment protection for Active Record models.
  if respond_to?(:enforce_ssl_redirect)
    config.ssl_options = { redirect: { status: 307, body: "TEMPORARY REDIRECT" } }
  end

  # Disable host validation to allow any host
  config.hosts.clear

  # Raise error on page load if there are pending migrations.
  config.active_record.migration_error = :page_load

  # Highlight code that triggered database queries in logs.
  config.active_record.verbose_query_logs = true

  # Debug mode disables concatenation and preprocessing of assets.
  # This option may cause significant delays in view rendering with a large
  # number of asset files.
  config.assets.debug = true

  # Suppress logger output for asset requests.
  config.assets.quiet = true

  # Raises error for missing translations.
  # config.i18n.raise_on_missing_translations = true

  # Annotate rendered view with file and line number.
  config.view_component.show_previews = true

  # Use an evented file watcher to asynchronously detect changes in source code,
  # routes, locales, etc. This feature depends on the listen gem.
  config.file_watcher = ActiveSupport::EventedFileUpdateChecker

  # Uncomment if you wish to allow Action Cable connections from any origin.
  # config.action_cable.disable_request_forgery_protection = true

  # Configure Action Mailer
  config.action_mailer.raise_delivery_errors = false
  config.action_mailer.default_url_options = { host: 'localhost', port: 3000 }
  
  # Use letter_opener to preview emails in browser
  if defined?(LetterOpener)
    config.action_mailer.delivery_method = :letter_opener
    config.action_mailer.perform_deliveries = true
  else
    config.action_mailer.delivery_method = :test
  end

  # Log all HTTP requests (optional, can slow down development)
  # config.log_level = :debug

  # Require SSL in development (optional)
  # config.force_ssl = true

  # Configure Pundit to log policy denials
  # config.active_support.hash_with_indifferent_access = true
end
