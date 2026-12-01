module ApplicationHelper
  def money(value) = "#{number_with_precision(value, precision: 2, delimiter: ' ')} #{t('common.currency')}"
  def stars(n)     = "★" * n.to_i + "☆" * (5 - n.to_i)

  def status_label(key)   = t("order_status.#{key}")
  def delivery_label(key) = t("delivery_methods.#{key}")
  def payment_label(key)  = t("payment_methods.#{key}")

  COVER_EXTENSIONS = %w[jpg jpeg png webp].freeze

  # Статична обкладинка з папки public/covers: файл називається за ISBN книги,
  # наприклад public/covers/978-966-00-0001-0.jpg. Такі файли лежать у репозиторії,
  # тому не зникають на хостингу з тимчасовою файловою системою.
  def static_cover_path(book)
    return nil unless book.isbn.to_s.match?(/\A[\w\-]+\z/)

    COVER_EXTENSIONS.each do |ext|
      name = "#{book.isbn}.#{ext}"
      return "/covers/#{name}" if Rails.public_path.join("covers", name).file?
    end
    nil
  end

  # Чи існує завантажена через адмін-панель обкладинка фізично.
  # На хостингу з тимчасовою файловою системою файли зникають після перезапуску,
  # а записи в базі лишаються — тоді показуємо статичну обкладинку або заглушку.
  def stored_cover?(book)
    return false unless book.cover.attached?

    blob = book.cover.blob
    blob.service.exist?(blob.key)
  rescue StandardError
    false
  end

  # Колір обкладинки-заглушки залежить від книги
  def cover_hue(book) = (book.id.to_i * 47) % 360

  # Посилання для перемикання мови із збереженням поточної сторінки
  def locale_path(locale)
    "#{request.path}?#{request.query_parameters.merge('locale' => locale.to_s).to_query}"
  end

  def errors_for(record)
    return if record.nil? || record.errors.empty?

    content_tag(:div, class: "alert alert-danger") do
      content_tag(:ul, class: "mb-0") do
        safe_join(record.errors.full_messages.map { |m| content_tag(:li, m) })
      end
    end
  end
end
