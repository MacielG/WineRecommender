# Puma da demonstração pública: instância gratuita única (512 MB),
# processo único com threads. O worker Sidekiq roda como processo
# irmão pelo bin/demo-start.sh — cluster mode aqui só duplicaria a
# memória, sem servir um visitante a mais.
threads_count = ENV.fetch("RAILS_MAX_THREADS", 5).to_i
threads threads_count, threads_count

port ENV.fetch("PORT", 3000)
environment ENV.fetch("RAILS_ENV", "production")
pidfile ENV.fetch("PIDFILE", "tmp/pids/demo-server.pid")
