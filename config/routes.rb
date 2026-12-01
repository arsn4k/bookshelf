Rails.application.routes.draw do
  devise_for :users
  root "books#index"

  # Перевірка працездатності (використовується хостингом)
  get "up" => "rails/health#show", as: :rails_health_check

  resources :books, only: %i[index show] do
    resources :reviews, only: %i[create destroy]
  end

  get    "cart",                to: "carts#show",        as: :cart
  post   "cart/add/:book_id",   to: "carts#add",         as: :add_to_cart
  patch  "cart/items/:book_id", to: "carts#update_item", as: :update_cart_item
  delete "cart/items/:book_id", to: "carts#remove",      as: :remove_cart_item

  resources :orders, only: %i[index show new create] do
    member do
      get :payment
      post :simulate_payment if Rails.env.development?
    end
  end
  post "payments/callback", to: "payments#callback", as: :payments_callback

  resources :contact_messages, only: %i[new create]

  namespace :admin do
    root "books#index"
    resources :books
    resources :authors,    only: %i[index create destroy]
    resources :categories, only: %i[index create destroy]
    resources :orders,     only: %i[index show update]
    resources :contact_messages, only: %i[index update]
  end
end
