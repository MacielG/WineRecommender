Sidekiq.configure_server do |config|
  config.redis = { url: ENV.fetch("REDIS_URL", "redis://localhost:6379/1") }
  config.server_middleware do |chain|
    chain.add SidekiqScheduler::SidekiqSchedulerServerMiddleware
  end
  config.schedule_file = "config/sidekiq_scheduler.yml" if File.exist?("config/sidekiq_scheduler.yml")
end

Sidekiq.configure_client do |config|
  config.redis = { url: ENV.fetch("REDIS_URL", "redis://localhost:6379/1") }
end
