class Cart
  Line = Struct.new(:book, :quantity) do
    def subtotal = book.price * quantity
  end

  def initialize(session)
    @data = (session[:cart] ||= {})
  end

  def add(book, qty = 1)
    set(book, @data[book.id.to_s].to_i + qty)
  end

  def set(book, qty)
    qty = qty.to_i.clamp(0, book.stock) # не більше, ніж є на складі
    qty.zero? ? remove(book) : @data[book.id.to_s] = qty
  end

  def remove(book) = @data.delete(book.id.to_s)
  def clear        = @data.clear
  def empty?       = @data.empty?
  def count        = @data.values.sum

  def lines
    Book.where(id: @data.keys).map { |b| Line.new(b, @data[b.id.to_s]) }
  end

  def total = lines.sum(&:subtotal)
end
