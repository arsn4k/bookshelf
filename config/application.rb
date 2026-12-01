require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "active_storage/engine"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_view/railtie"
require "action_cable/engine" # потрібен бібліотеці turbo-rails при eager_load у production
require "sprockets/railtie"

Bundler.require(*Rails.groups)

module Bookshelf
  class Application < Rails::Application
    config.load_defaults 7.1

    # Українська мова за замовчуванням
    config.i18n.default_locale = :uk
    config.i18n.available_locales = %i[uk en]
    config.i18n.fallbacks = [:en]

    # Action Cable (WebSocket) у проєкті не використовується — точку підключення вимкнено
    config.action_cable.mount_path = nil
  end
end
