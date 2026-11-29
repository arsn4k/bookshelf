module Admin
  class OrdersController < BaseController
    def index
      @orders = Order.includes(:user).order(created_at: :desc).page(params[:page]).per(20)
    end

    def show
      @order = Order.includes(order_items: :book).find(params[:id])
    end

    def update
      order  = Order.find(params[:id])
      status = params.require(:order).permit(:status)[:status]
      if status == "paid"
        order.mark_paid!
      else
        order.update(status: status)
      end
      redirect_to admin_order_path(order), notice: t("flash.status_updated")
    end
  end
end
