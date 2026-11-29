class BooksController < ApplicationController
  def index
    @books = Book.with_attached_cover.includes(:author)
                 .search(params[:q])
                 .in_category(params[:category_id])
                 .by_author(params[:author_id])
                 .price_between(params[:min_price], params[:max_price])
                 .order(:title)
                 .page(params[:page]).per(12)
  end

  def show
    @book    = Book.includes(:author, :categories).find(params[:id])
    @reviews = @book.reviews.includes(:user).order(created_at: :desc)
    @review  = Review.new
    @my_review = @book.reviews.find_by(user_id: current_user.id) if user_signed_in?
  end
end
