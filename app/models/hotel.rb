class Hotel < ApplicationRecord
  belongs_to :trip

  validates :name, presence: true
  validates :price_per_night, numericality: { greater_than_or_equal_to: 0 }
  validates :check_in, :check_out, presence: true
  validate :check_out_after_check_in

  private

  def check_out_after_check_in
    return if check_in.blank? || check_out.blank?

    if check_out < check_in
      errors.add(:check_out, "musi być po dacie zameldowania")
    end
  end
end
