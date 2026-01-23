class Review < ApplicationRecord
  belongs_to :user
  belongs_to :trip

  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :user_id, uniqueness: { scope: :trip_id, message: "już ocenił tę wycieczkę" }
end
