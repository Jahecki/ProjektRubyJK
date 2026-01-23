class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip

  def create
    @review = @trip.reviews.build(review_params)
    @review.user = current_user

    if @review.save
      redirect_to @trip, notice: 'Recenzja została dodana.'
    else
      redirect_to @trip, alert: "Błąd: #{@review.errors.full_messages.join(', ')}"
    end
  end

  def destroy
    @review = @trip.reviews.find(params[:id])
    if @review.user == current_user
      @review.destroy
      redirect_to @trip, notice: 'Recenzja została usunięta.'
    else
      redirect_to @trip, alert: 'Nie możesz usunąć tej recenzji.'
    end
  end

  private

  def set_trip
    @trip = Trip.find(params[:trip_id])
  end

  def review_params
    params.require(:review).permit(:rating, :comment)
  end
end
