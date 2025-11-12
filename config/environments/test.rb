require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Settings specified here will take precedence over those in config/application.rb.

  config.cache_classes = true

  # Eager loading loads your whole application. When running a single test locally,
  # this is usually not necessary. However, it's recommended to do so in continuous
  # integration systems to assure the test suite's behavior is consistent across
  # machines.
  config.eager_load = ENV["CI"].present?

  # Configure public file server for tests with Cache-Control for performance.
  config.public_file_server.enabled = true
  config.public_file_server.headers = {
    "Cache-Control" => "public, max-age=#{1.hour.to_i}"
  }

  # Show full error reports and disable caching.
  config.consider_all_requests_local       = true
  config.action_controller.perform_caching = false
  config.cache_store = :null_store

  # Render exception templates for rescues by default, as it's faster than activating the request into a full Rails stack.
  config.action_dispatch.show_exceptions = false

  # Disable request forgery protection in test environment.
  config.action_controller.allow_forgery_protection = false

  # Store uploaded files on the local file system in a temporary directory.
  config.active_storage.service = :test

  config.action_mailer.perform_caching = false

  # Tell Action Mailer not to deliver emails to the real world.
  # The :test delivery method accumulates sent emails in the
  # ActionMailer::Base.deliveries array.
  config.action_mailer.delivery_method = :test
  config.action_mailer.default_url_options = { host: 'localhost', port: 3000 }

  # Print deprecation notices to stderr.
  config.active_support.deprecation = :stderr

  # Raise exceptions instead of rendering exception templates.
  # config.action_dispatch.show_exceptions = false

  # Disable request forgery protection in test environment.
  # config.action_controller.allow_forgery_protection = false

  # Tell Action Mailer not to deliver emails to the real world.
  # The :test delivery method accumulates sent emails in the
  # ActionMailer::Base.deliveries array.
  # config.action_mailer.delivery_method = :test

  # Raise and print deprecations to stderr.
  config.active_support.deprecation = :stderr

  # Raise exceptions for disallowed deprecations.
  config.active_support.disallowed_deprecation = :raise

  # Tell Active Support which deprecation messages to disallow.
  config.active_support.disallowed_deprecation_warnings = []

  # Raises error for missing translations
  # config.i18n.raise_on_missing_translations = true

  # Annotate rendered view with file and line number.
  config.view_component.show_previews = false

  # Use SQL for query cache to avoid side effects.
  config.active_record.query_cache_enabled = false

  # Sidekiq configuration for tests
  config.active_job.queue_adapter = :sidekiq
  Sidekiq.configure_server { |config| config.redis = { url: 'redis://localhost:6379/1' } }
  Sidekiq.configure_client { |config| config.redis = { url: 'redis://localhost:6379/1' } }
end
