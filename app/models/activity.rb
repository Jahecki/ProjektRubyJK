class Activity < ApplicationRecord
  belongs_to :trip
  validates :description, presence: true
  validates :cost, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
