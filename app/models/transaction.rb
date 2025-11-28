class Transaction < ApplicationRecord
  belongs_to :user
  belongs_to :category

  validates :amount, presence: true
  validates :date, presence: true
  validates :category_id, presence: true
end
