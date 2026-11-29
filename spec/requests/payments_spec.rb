require "rails_helper"

RSpec.describe "Payments callback", type: :request do
  let(:order) { create(:order) }
  let(:book)  { create(:book, stock: 10) }

  before do
    ENV["LIQPAY_PUBLIC_KEY"]  = "public"
    ENV["LIQPAY_PRIVATE_KEY"] = "private"
    create(:order_item, order: order, book: book, quantity: 2)
  end

  def callback(status, signature: nil)
    data = Base64.strict_encode64({ order_id: order.id.to_s, status: status }.to_json)
    post payments_callback_path, params: { data: data, signature: signature || LiqpayForm.sign(data) }
  end

  it "позначає замовлення оплаченим при коректному підписі" do
    callback("success")
    expect(order.reload).to be_paid
    expect(book.reload.stock).to eq(8)
  end

  it "відхиляє запит із неправильним підписом" do
    callback("success", signature: "wrong")
    expect(response).to have_http_status(:bad_request)
    expect(order.reload).to be_pending
  end
end
