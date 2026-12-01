require "rails_helper"

RSpec.describe ApplicationHelper, type: :helper do
  describe "#static_cover_path" do
    let(:book) { build(:book, isbn: "978-966-99-9999-0") }
    let(:file) { Rails.public_path.join("covers", "978-966-99-9999-0.jpg") }

    after { FileUtils.rm_f(file) }

    it "повертає nil, якщо файлу обкладинки немає" do
      expect(helper.static_cover_path(book)).to be_nil
    end

    it "повертає шлях до файлу з папки public/covers" do
      FileUtils.mkdir_p(file.dirname)
      FileUtils.touch(file)
      expect(helper.static_cover_path(book)).to eq("/covers/978-966-99-9999-0.jpg")
    end

    it "ігнорує небезпечні значення ISBN" do
      expect(helper.static_cover_path(build(:book, isbn: "../secret"))).to be_nil
    end
  end

  describe "#stored_cover?" do
    it "повертає false, якщо обкладинку не завантажено" do
      expect(helper.stored_cover?(build(:book))).to be(false)
    end
  end
end
