class TripsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip, only: %i[ show edit update destroy toggle_public hotels_partial activities_partial reviews_partial ]
  before_action :require_ownership, only: %i[ edit update destroy toggle_public ]
  before_action :set_trip_for_clone, only: [:clone]

  


  def hotels_partial
    @hotels = @trip.hotels.order(check_in: :asc)
    render partial: 'hotels_list', locals: { hotels: @hotels, trip: @trip }
  end

  def activities_partial
    @activities = @trip.activities.order(date: :asc, time: :asc)
    @activities_by_date = @activities.group_by(&:date)
    render partial: 'activities_timeline', locals: { activities_by_date: @activities_by_date, trip: @trip }
  end

  def reviews_partial
    @reviews = @trip.reviews.includes(:user).order(created_at: :desc)
    @user_review = @trip.reviews.find_by(user: current_user)
    render partial: 'reviews_section', locals: { reviews: @reviews, user_review: @user_review, trip: @trip }
  end

  
end
