require "rails_helper"

RSpec.describe Book, type: :model do
  it { is_expected.to belong_to(:author) }
  it { is_expected.to validate_presence_of(:title) }
  it { is_expected.to validate_numericality_of(:price).is_greater_than(0) }

  it "знаходить книги за частиною назви" do
    create(:book, title: "Кобзар")
    create(:book, title: "Енеїда")
    expect(Book.search("Кобз").pluck(:title)).to eq(["Кобзар"])
  end

  it "рахує середню оцінку" do
    book = create(:book)
    create(:review, book: book, rating: 5)
    create(:review, book: book, rating: 4)
    expect(book.average_rating).to eq(4.5)
  end
end
