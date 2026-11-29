class Review < ApplicationRecord
  belongs_to :user
  belongs_to :book

  validates :rating, inclusion: { in: 1..5 }
  validates :body, presence: true, length: { minimum: 10, maximum: 2000 }
  validates :user_id, uniqueness: { scope: :book_id, message: ->(_object, _data) { I18n.t("review.already_reviewed") } }
end
