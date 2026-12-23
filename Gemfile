source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.3.0"

# Rails
gem "rails", "~> 7.1.0"

# The original asset pipeline for Rails [https://github.com/rails/sprockets-rails]
gem "sprockets-rails"
gem "pg", "~> 1.5"
gem "puma", "~> 6.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"
gem "redis", "~> 5.0"
gem "connection_pool", "< 3"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Authentication
gem "devise", "~> 4.9"
gem "devise-i18n"

# Authorization
gem "pundit", "~> 2.3"

# External APIs
gem "httparty", "~> 0.21"

# Recommendation Engine
gem "numo-narray", "~> 0.9", require: "numo/narray"

# Charts
gem "chartkick"

# Styling
gem "bootstrap", "~> 5.3"
gem "sassc-rails"

# PDF Generation
gem "prawn"
gem "prawn-table"

# CSV
gem "csv"

# Geolocation
gem "geocoder"

# Background Jobs
gem "sidekiq", "~> 7.1"
gem "sidekiq-scheduler"

# File Uploads
gem "aws-sdk-s3", require: false

# Testing
gem "rspec-rails", "~> 6.0", group: [:development, :test]
gem "factory_bot_rails"
gem "faker"

group :test do
  gem "rails-controller-testing"
  gem "shoulda-matchers", "~> 6.0"
end

# Development
group :development, :test do
  gem "debug", platforms: %i[ mri mingw x64_mingw ]
  gem "dotenv-rails"
end

group :development do
  gem "web-console"
  gem "rack-mini-profiler"
  gem "letter_opener"
end

group :production do
  gem "aws-sdk-s3"
end

# Utilities
gem "pagy", "~> 6.0"
gem "kaminari"
gem "phone"
