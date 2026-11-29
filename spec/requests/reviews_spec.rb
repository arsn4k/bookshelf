require "rails_helper"

RSpec.describe "Reviews", type: :request do
  let(:user) { create(:user) }
  let(:book) { create(:book) }

  before { sign_in user }

  it "створює відгук" do
    expect {
      post book_reviews_path(book), params: { review: { rating: 5, body: "Чудова книга, раджу всім!" } }
    }.to change(Review, :count).by(1)
  end

  it "не дозволяє другий відгук від того самого користувача" do
    create(:review, user: user, book: book)
    expect {
      post book_reviews_path(book), params: { review: { rating: 4, body: "Ще один відгук до книги" } }
    }.not_to change(Review, :count)
  end
end
