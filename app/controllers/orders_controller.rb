class OrdersController < ApplicationController
  before_action :authenticate_user!

  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  def show
    @order = current_user.orders.includes(order_items: :book).find(params[:id])
  end

  def new
    return redirect_to(cart_path, alert: t("errors.cart_empty")) if current_cart.empty?

    @order = current_user.orders.new(phone: current_user.phone)
    @lines = current_cart.lines
  end

  def create
    order = PlaceOrder.new(cart: current_cart, user: current_user, params: order_params).call
    current_cart.clear
    if order.payment_card?
      redirect_to payment_order_path(order)
    else
      redirect_to order, notice: t("flash.order_cash")
    end
  rescue PlaceOrder::Error => e
    @order = current_user.orders.new(order_params)
    @lines = current_cart.lines
    flash.now[:alert] = e.message
    render :new, status: :unprocessable_entity
  end

  def payment
    @order = current_user.orders.find(params[:id])
    return redirect_to(@order) unless @order.pending? && @order.payment_card?

    return unless LiqpayForm.configured?

    @liqpay = LiqpayForm.new(@order, result_url: order_url(@order), server_url: payments_callback_url)
  end

  # Імітація оплати — лише в режимі розробки (коли немає ключів LiqPay)
  def simulate_payment
    return head(:not_found) unless Rails.env.development?

    order = current_user.orders.find(params[:id])
    order.mark_paid!
    redirect_to order, notice: t("flash.payment_simulated")
  end

  private

  def order_params
    params.require(:order).permit(:delivery_method, :payment_method, :phone, :address, :branch)
  end
end
