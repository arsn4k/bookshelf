class PaymentsController < ApplicationController
  skip_forgery_protection only: :callback # запит надходить від платіжного шлюзу

  def callback
    data      = params[:data].to_s
    signature = params[:signature].to_s
    expected  = LiqpayForm.sign(data)
    return head(:bad_request) unless ActiveSupport::SecurityUtils.secure_compare(expected, signature)

    payload = JSON.parse(Base64.decode64(data))
    order   = Order.find_by(id: payload["order_id"])
    return head(:not_found) unless order

    order.mark_paid! if %w[success sandbox].include?(payload["status"])
    head :ok
  end
end
