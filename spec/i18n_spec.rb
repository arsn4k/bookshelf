require "rails_helper"

RSpec.describe "Переклади" do
  def flatten_keys(hash, prefix = nil)
    hash.flat_map do |key, value|
      path = [prefix, key].compact.join(".")
      value.is_a?(Hash) ? flatten_keys(value, path) : [path]
    end
  end

  it "українська та англійська мають однаковий набір ключів" do
    uk = YAML.load_file(Rails.root.join("config/locales/uk.yml"))["uk"]
    en = YAML.load_file(Rails.root.join("config/locales/en.yml"))["en"]
    expect(flatten_keys(uk).sort).to eq(flatten_keys(en).sort)
  end
end
