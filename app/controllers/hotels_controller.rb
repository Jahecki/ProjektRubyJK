class HotelsController < ApplicationController
  before_action :set_trip

  def create
    @hotel = @trip.hotels.build(hotel_params)

    if @hotel.save
      redirect_to trip_path(@trip, tab: 'hotels'), notice: 'Hotel został dodany.'
    else
      redirect_to trip_path(@trip, tab: 'hotels'), alert: 'Nie udało się dodać hotelu.'
    end
  end

  def destroy
    @hotel = @trip.hotels.find(params[:id])
    @hotel.destroy
    redirect_to trip_path(@trip, tab: 'hotels'), notice: 'Rezerwacja hotelu została usunięta.'
  end

  private

  def set_trip
    @trip = Trip.find(params[:trip_id])
  end

  def hotel_params
    params.require(:hotel).permit(:name, :address, :price_per_night, :check_in, :check_out)
  end
end
