# Демонстраційні дані. ISBN умовні (тільки для навчального проєкту).
admin = User.find_or_initialize_by(email: "admin@example.com")
if admin.new_record?
  admin.assign_attributes(name: "Адміністратор", password: ENV.fetch("ADMIN_PASSWORD", "admin12345"), admin: true)
  admin.save!
end

categories = %w[Поезія Проза Драма Класика Повість].index_with { |n| Category.find_or_create_by!(name: n) }

data = [
  ["Кобзар", "Тарас Шевченко", %w[Поезія Класика], 420, 15, 1840],
  ["Лісова пісня", "Леся Українка", %w[Драма Класика], 260, 12, 1911],
  ["Тіні забутих предків", "Михайло Коцюбинський", %w[Повість Класика], 220, 20, 1911],
  ["Захар Беркут", "Іван Франко", %w[Проза Класика], 280, 9, 1883],
  ["Камінний хрест", "Василь Стефаник", %w[Проза Класика], 190, 7, 1900],
  ["Земля", "Ольга Кобилянська", %w[Повість Класика], 240, 10, 1902],
  ["Маруся Чурай", "Ліна Костенко", %w[Поезія], 330, 14, 1979],
  ["Енеїда", "Іван Котляревський", %w[Поезія Класика], 310, 8, 1798],
  ["Кайдашева сім'я", "Іван Нечуй-Левицький", %w[Повість Класика], 230, 18, 1879],
  ["Fata Morgana", "Михайло Коцюбинський", %w[Проза], 250, 6, 1910],
  ["Intermezzo", "Михайло Коцюбинський", %w[Проза], 175, 11, 1909],
  ["Хіба ревуть воли, як ясла повні?", "Панас Мирний", %w[Проза Класика], 450, 5, 1880]
]

data.each_with_index do |(title, author_name, cats, price, stock, year), i|
  author = Author.find_or_create_by!(name: author_name)
  Book.find_or_create_by!(isbn: format("978-966-00-%04d-0", i + 1)) do |b|
    b.title = title
    b.author = author
    b.price = price
    b.stock = stock
    b.year = year
    b.language = "uk"
    b.pages = 120 + i * 17
    b.publisher = "Демо-видавництво"
    b.description = "Класичний твір української літератури. Демонстраційний опис для навчального проєкту."
    b.categories = cats.map { |c| categories.fetch(c) }
  end
end

puts "Seed готово: #{Book.count} книг, #{Author.count} авторів, адміністратор admin@example.com"
