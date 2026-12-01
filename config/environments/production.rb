require "active_support/core_ext/integer/time"

Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = true
  config.consider_all_requests_local = false
  config.action_controller.perform_caching = true

  # Статичні файли роздає сам Rails, якщо задано RAILS_SERVE_STATIC_FILES=1
  config.public_file_server.enabled = ENV["RAILS_SERVE_STATIC_FILES"].present?
  config.assets.compile = false

  # Увага: диск більшості хмарних платформ тимчасовий — для обкладинок
  # у реальному проєкті підключіть зовнішнє сховище (S3 тощо).
  config.active_storage.service = :local

  config.force_ssl = ENV["FORCE_SSL"] != "0"
  # Перевірка працездатності /up не перенаправляється на HTTPS
  config.ssl_options = { redirect: { exclude: ->(request) { request.path == "/up" } } }

  config.logger = ActiveSupport::Logger.new($stdout)
  config.log_level = ENV.fetch("RAILS_LOG_LEVEL", "info")
  config.log_tags = [:request_id]

  config.i18n.fallbacks = true
  config.active_support.report_deprecations = false
  config.active_record.dump_schema_after_migration = false

  config.action_mailer.perform_caching = false
  config.action_mailer.default_url_options = { host: ENV.fetch("APP_HOST", "example.com"), protocol: "https" }
end
