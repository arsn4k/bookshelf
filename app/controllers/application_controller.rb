class ApplicationController < ActionController::Base
  before_action :set_locale
  before_action :configure_permitted_parameters, if: :devise_controller?
  helper_method :current_cart

  def current_cart = (@current_cart ||= Cart.new(session))

  protected

  # Мова: ?locale=uk|en запам'ятовується в сесії
  def set_locale
    requested = params[:locale].to_s
    session[:locale] = requested if I18n.available_locales.map(&:to_s).include?(requested)
    I18n.locale = session[:locale] || I18n.default_locale
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up,        keys: %i[name phone])
    devise_parameter_sanitizer.permit(:account_update, keys: %i[name phone])
  end
end
