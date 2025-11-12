# Multi-stage build for smaller image
FROM ruby:3.3.0-slim as builder

RUN apt-get update && apt-get install -y \
  build-essential \
  postgresql-client \
  libpq-dev \
  git \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install --without development test --deployment --frozen

COPY . .

FROM ruby:3.3.0-slim

RUN apt-get update && apt-get install -y \
  postgresql-client \
  libpq5 \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=builder /usr/local/bundle /usr/local/bundle
COPY --from=builder /app .

ENV RAILS_LOG_TO_STDOUT=true
ENV RAILS_ENV=production

EXPOSE 3000

CMD ["bash", "-c", "bundle exec rails db:migrate && bundle exec puma -b 0.0.0.0"]
