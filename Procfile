web: bundle exec puma -t 5:5 -w 1 -b unix:///tmp/render-socket.sock -e $RAILS_ENV
worker: bundle exec sidekiq -e $RAILS_ENV -c 5
scheduler: bundle exec sidekiq-scheduler
