require "rails_helper"

RSpec.describe "Локалізація", type: :request do
  it "показує інтерфейс українською за замовчуванням" do
    get books_path
    expect(response.body).to include("Каталог книг")
  end

  it "перемикається на англійську й запам'ятовує вибір у сесії" do
    get books_path(locale: "en")
    expect(response.body).to include("Book catalog")
    get books_path
    expect(response.body).to include("Book catalog")
  end

  it "ігнорує невідому мову" do
    get books_path(locale: "xx")
    expect(response.body).to include("Каталог книг")
  end
end
