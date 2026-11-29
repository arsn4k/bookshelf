class Book < ApplicationRecord
  belongs_to :author
  has_and_belongs_to_many :categories
  has_many :reviews,     dependent: :destroy
  has_many :order_items, dependent: :restrict_with_error
  has_one_attached :cover

  validates :title, :isbn, presence: true
  validates :isbn, uniqueness: true
  validates :price, numericality: { greater_than: 0 }
  validates :stock, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  def self.like_operator
    connection.adapter_name.downcase.include?("postgres") ? "ILIKE" : "LIKE"
  end

  scope :search, ->(q) {
    where("books.title #{like_operator} ?", "%#{sanitize_sql_like(q)}%") if q.present?
  }
  scope :in_category, ->(id) { joins(:categories).where(categories: { id: id }) if id.present? }
  scope :by_author,   ->(id) { where(author_id: id) if id.present? }
  scope :price_between, ->(min, max) {
    rel = all
    rel = rel.where("books.price >= ?", min) if min.present?
    rel = rel.where("books.price <= ?", max) if max.present?
    rel
  }

  def average_rating
    reviews.average(:rating)&.round(1)
  end

  def in_stock? = stock.positive?
end
