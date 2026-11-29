FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    name { "Тестовий користувач" }
    password { "password123" }
    trait(:admin) { admin { true } }
  end

  factory :author do
    sequence(:name) { |n| "Автор #{n}" }
  end

  factory :book do
    sequence(:title) { |n| "Книга #{n}" }
    sequence(:isbn)  { |n| "978-966-99-#{n.to_s.rjust(4, '0')}-0" }
    author
    price { 200 }
    stock { 10 }
  end

  factory :review do
    user
    book
    rating { 5 }
    body { "Чудова книга, раджу всім!" }
  end

  factory :order do
    user
    delivery_method { "pickup" }
    payment_method  { "card" }
    phone { "0501234567" }
    delivery_cost { 0 }
  end

  factory :order_item do
    order
    book
    quantity { 1 }
    unit_price { 100 }
  end
end
