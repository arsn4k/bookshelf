# Оформлення замовлення: уся операція виконується в транзакції
class PlaceOrder
  class Error < StandardError; end

  def initialize(cart:, user:, params:)
    @cart = cart
    @user = user
    @params = params
  end

  def call
    raise Error, I18n.t("errors.cart_empty") if @cart.empty?

    order = @user.orders.new(@params)
    Order.transaction do
      @cart.lines.each do |line|
        book = Book.lock.find(line.book.id)
        raise Error, I18n.t("errors.insufficient_stock", title: book.title) if book.stock < line.quantity

        order.order_items.build(book: book, quantity: line.quantity, unit_price: book.price)
      end
      order.delivery_cost = DeliveryCalculator.call(order.delivery_method, order.items_total)
      order.save!
      order.reserve_stock! if order.payment_cash_on_delivery?
    end
    OrderMailer.confirmation(order).deliver_later if order.payment_cash_on_delivery?
    order
  rescue ActiveRecord::RecordInvalid => e
    raise Error, e.record.errors.full_messages.to_sentence
  end
end
