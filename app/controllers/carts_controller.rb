class CartsController < ApplicationController
  def show
    @lines = current_cart.lines
  end

  def add
    book = Book.find(params[:book_id])
    current_cart.add(book, params.fetch(:quantity, 1).to_i)
    redirect_back fallback_location: cart_path, notice: t("flash.cart_added", title: book.title)
  end

  def update_item
    book = Book.find(params[:book_id])
    current_cart.set(book, params[:quantity])
    redirect_to cart_path
  end

  def remove
    book = Book.find(params[:book_id])
    current_cart.remove(book)
    redirect_to cart_path, notice: t("flash.cart_removed")
  end
end
