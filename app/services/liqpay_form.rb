require "base64"
require "digest"
require "json"

# Формування підписаної форми для платіжного шлюзу LiqPay
class LiqpayForm
  CHECKOUT_URL = "https://www.liqpay.ua/api/3/checkout"

  def self.configured?
    ENV["LIQPAY_PUBLIC_KEY"].present? && ENV["LIQPAY_PRIVATE_KEY"].present?
  end

  def self.sign(data)
    key = ENV["LIQPAY_PRIVATE_KEY"].to_s
    Base64.strict_encode64(Digest::SHA1.digest(key + data + key))
  end

  def initialize(order, result_url:, server_url:)
    @order = order
    @result_url = result_url
    @server_url = server_url
  end

  def data
    @data ||= Base64.strict_encode64({
      version: 3, action: "pay", currency: "UAH", language: "uk",
      public_key:  ENV["LIQPAY_PUBLIC_KEY"],
      amount:      @order.total.to_f,
      description: I18n.t("payment.description", id: @order.id),
      order_id:    @order.id.to_s,
      result_url:  @result_url,
      server_url:  @server_url
    }.to_json)
  end

  def signature = self.class.sign(data)
end
