class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  enum :status,          { pending: 0, paid: 1, shipped: 2, completed: 3, cancelled: 4 }
  enum :delivery_method, { pickup: 0, courier: 1, post_office: 2 }, prefix: :delivery, validate: true
  enum :payment_method,  { card: 0, cash_on_delivery: 1 },          prefix: :payment,  validate: true

  validates :phone, presence: true
  validates :address, presence: true, if: :delivery_courier?
  validates :branch,  presence: true, if: :delivery_post_office?

  def items_total = order_items.to_a.sum(&:subtotal)
  def total       = items_total + delivery_cost

  # Зменшує залишок на складі за позиціями замовлення
  def reserve_stock!
    order_items.includes(:book).each { |i| i.book.decrement!(:stock, i.quantity) }
  end

  def mark_paid!
    return if paid?

    transaction do
      reserve_stock!
      paid!
    end
    OrderMailer.confirmation(self).deliver_later
  end
end
