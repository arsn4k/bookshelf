require "rails_helper"

RSpec.describe DeliveryCalculator do
  it("самовивіз безкоштовний")            { expect(described_class.call("pickup", 100)).to eq(0) }
  it("кур'єр коштує 120 до порогу")       { expect(described_class.call("courier", 500)).to eq(120) }
  it("відділення коштує 70 до порогу")    { expect(described_class.call("post_office", 500)).to eq(70) }
  it("від 800 грн доставка безкоштовна")  { expect(described_class.call("courier", 800)).to eq(0) }
end
