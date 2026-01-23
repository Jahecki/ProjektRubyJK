class ActivitiesController < ApplicationController
  def create
    @trip = Trip.find(params[:trip_id])
    @activity = @trip.activities.build(activity_params)
    
    if @activity.save
      redirect_to trip_path(@trip, tab: 'plan'), notice: 'Aktywność dodana.'
    else
      redirect_to trip_path(@trip, tab: 'plan'), alert: 'Nie udało się dodać aktywności.'
    end
  end

  def destroy
    @activity = Activity.find(params[:id])
    @activity.destroy
    redirect_to trip_path(@activity.trip), notice: 'Aktywność usunięta.'
  end

  private

  def activity_params
    params.require(:activity).permit(:date, :time, :description, :cost)
  end
end
