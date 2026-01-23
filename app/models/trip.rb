class Trip < ApplicationRecord
  belongs_to :user
  has_many :activities, dependent: :destroy
  has_many :hotels, dependent: :destroy
  has_many :reviews, dependent: :destroy

  scope :public_trips, -> { where(public: true) }

  # Walidacja: data rozpoczęcia nie może być w przeszłości
  validate :start_date_cannot_be_in_past, on: :create

  def average_rating
    reviews.average(:rating)&.round(1) || 0.0
  end

  private

  def start_date_cannot_be_in_past
    if start_date.present? && start_date < Date.today
      errors.add(:start_date, "nie może być w przeszłości")
    end
  end
end
