class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :orders,  dependent: :restrict_with_error
  has_many :reviews, dependent: :destroy

  validates :name, presence: true, length: { maximum: 80 }
end
