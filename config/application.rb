require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module WineRecommender
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.1

    # Please, add to the load_path only the directories that match your spec.
    # config.load_paths += Dir["#{config.root}/extras"]

    # Don't generate system test files.
    config.generators.system_tests = nil

    # Configuration for the application, environment, and third-party gems
    # used by your application.

    # Time zone configuration
    config.time_zone = "UTC"
    config.active_record.default_timezone = :utc

    # I18n configuration
    config.i18n.default_locale = :en
    config.i18n.load_path += Dir[Rails.root.join('config', 'locales', '*.{rb,yml}').to_s]

    # Autoload lib directory
    config.autoload_paths += %W(#{config.root}/lib)

    # Activate Pundit
    config.autoload_paths << "#{config.root}/app/policies"

    # Custom configuration for WineRecommender
    config.active_storage.service = :amazon if Rails.env.production?
    config.active_storage.service = :local if Rails.env.development?

    # CORS configuration (if needed for API)
    # config.middleware.insert_before 0, Rack::Cors do
    #   allow do
    #     origins 'localhost', '127.0.0.1'
    #     resource '*', headers: :any, methods: [:get, :post, :put, :patch, :delete]
    #   end
    # end

    # Middleware configuration
    config.middleware.use Rack::MethodOverride

    # ActionCable configuration (if using WebSockets)
    # config.action_cable.mount_path = '/cable'
    # config.action_cable.url = 'wss://example.com/cable'

    # Sidekiq configuration for background jobs
    config.active_job.queue_adapter = :sidekiq

    # Asset configuration
    config.assets.precompile += %w(
      bootstrap.min.js
      bootstrap.bundle.min.js
    )
  end
end
