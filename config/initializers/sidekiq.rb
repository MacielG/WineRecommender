Sidekiq.configure_server do |config|
  config.redis = { url: ENV.fetch("REDIS_URL", "redis://localhost:6379/1") }
  # Sem middleware manual e sem schedule_file: as duas referências que
  # estavam aqui não existem nas gems instaladas — e a primeira matava
  # o worker no boot, medido no Render e na prova (Runs #31/#32):
  # "uninitialized constant
  # SidekiqScheduler::SidekiqSchedulerServerMiddleware" neste arquivo,
  # dentro de configure_server (que só executa em processo servidor —
  # por isso o processo web nunca tropeçou nela). Na sidekiq-scheduler
  # 6.0.2 (a do Gemfile.lock), a constante NÃO existe: grep no artefato
  # publicado da gem, zero ocorrências de "ServerMiddleware" (idem nos
  # artefatos 2.2.2 e 3.1.0). A gem se autorregistra pelo próprio
  # lib/sidekiq-scheduler.rb (Sidekiq.configure_server +
  # config.on(:startup)), sem chain.add nenhum — o README da 6.0.2 nem
  # menciona middleware. E `config.schedule_file=` não existe nem no
  # sidekiq 7.3.9 nem na sidekiq-scheduler 6.0.2 (grep nos dois
  # artefatos); a linha era inerte só porque
  # config/sidekiq_scheduler.yml não existe neste repo — a próxima
  # mina do mesmo tipo se o arquivo aparecesse. Se um dia houver
  # agenda recorrente, o lugar documentado dela (README da 6.0.2) é a
  # seção :scheduler: → :schedule: da configuração do Sidekiq.
end

Sidekiq.configure_client do |config|
  config.redis = { url: ENV.fetch("REDIS_URL", "redis://localhost:6379/1") }
end
