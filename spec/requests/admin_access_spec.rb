require "rails_helper"

RSpec.describe "Admin access", type: :request do
  it "не пускає звичайного користувача в адмін-панель" do
    sign_in create(:user)
    get admin_books_path
    expect(response).to redirect_to(root_path)
  end

  it "пускає адміністратора" do
    sign_in create(:user, :admin)
    get admin_books_path
    expect(response).to have_http_status(:ok)
  end
end
