require "rails_helper"

RSpec.describe PlaceOrder do
  let(:user) { create(:user) }
  let(:book) { create(:book, price: 200, stock: 5) }
  let(:cart) { Cart.new({}) }

  before { cart.add(book, 2) }

  def place(params) = described_class.new(cart: cart, user: user, params: params).call

  it "створює замовлення з кур'єрською доставкою та зменшує залишок (оплата при отриманні)" do
    order = place(delivery_method: "courier", payment_method: "cash_on_delivery",
                  phone: "0501234567", address: "вул. Січових Стрільців, 1")
    expect(order).to be_persisted
    expect(order.items_total).to eq(400)
    expect(order.delivery_cost).to eq(120)
    expect(book.reload.stock).to eq(3)
  end

  it "відхиляє кур'єрську доставку без адреси" do
    expect { place(delivery_method: "courier", payment_method: "card", phone: "050") }
      .to raise_error(PlaceOrder::Error)
  end

  it "робить доставку безкоштовною від 800 грн" do
    cart.add(book, 2)
    order = place(delivery_method: "post_office", payment_method: "card", phone: "050", branch: "Київ, №1")
    expect(order.delivery_cost).to eq(0)
  end
end
