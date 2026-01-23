class DiscoverController < ApplicationController
  before_action :authenticate_user!

  def index
   
    @trips = Trip.public_trips.includes(:user, :reviews)

    
    if params[:query].present?
      @trips = @trips.where("LOWER(destination) LIKE ?", "%#{params[:query].downcase}%")
    end

    
    if params[:sort] == 'rating'
    
      @trips = @trips.left_joins(:reviews)
                     .group('trips.id')
                     .order(Arel.sql('AVG(COALESCE(reviews.rating, 0)) DESC, trips.created_at DESC'))
    else
      
      @trips = @trips.order(created_at: :desc)
    end

    @trips = @trips.page(params[:page]).per(9) if defined?(Kaminari)
  end
end
