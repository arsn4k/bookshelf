require "rails_helper"

RSpec.describe Cart do
  let(:book) { create(:book, stock: 3, price: 100) }
  let(:cart) { described_class.new({}) }

  it "не дозволяє перевищити залишок на складі" do
    cart.add(book, 5)
    expect(cart.lines.first.quantity).to eq(3)
  end

  it "рахує загальну суму" do
    cart.add(book, 2)
    expect(cart.total).to eq(200)
  end

  it "видаляє позицію при кількості 0" do
    cart.add(book, 1)
    cart.set(book, 0)
    expect(cart).to be_empty
  end
end
