class DeliveryCalculator
  FREE_FROM = 800 # безкоштовна доставка від, грн
  PRICES    = { "pickup" => 0, "courier" => 120, "post_office" => 70 }.freeze

  def self.call(method, subtotal)
    return 0 if method == "pickup" || subtotal >= FREE_FROM

    PRICES.fetch(method)
  end
end
