class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_book

  def create
    review = @book.reviews.build(review_params.merge(user: current_user))
    if review.save
      redirect_to @book, notice: t("flash.review_thanks")
    else
      redirect_to @book, alert: review.errors.full_messages.to_sentence
    end
  end

  def destroy
    review = if current_user.admin?
               @book.reviews.find(params[:id])
             else
               current_user.reviews.find_by!(id: params[:id], book_id: @book.id)
             end
    review.destroy
    redirect_to @book, notice: t("flash.review_deleted")
  end

  private

  def set_book = @book = Book.find(params[:book_id])
  def review_params = params.require(:review).permit(:rating, :body)
end
