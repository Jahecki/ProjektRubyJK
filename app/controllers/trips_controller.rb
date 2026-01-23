require 'ostruct'

class TripsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip, only: %i[ show edit update destroy toggle_public hotels_partial activities_partial reviews_partial ]
  before_action :require_ownership, only: %i[ edit update destroy toggle_public ]
  before_action :set_trip_for_clone, only: [:clone]


  def index
    @trips = current_user.trips
    @total_trips = @trips.count
    
   
    @favorite_destination = @trips.group(:destination).count.max_by { |k, v| v }&.first || "Brak"
    
    
    @next_trip = @trips.where('start_date >= ?', Date.today).order(:start_date).first
  end

 
  def show
    @activities = @trip.activities.order(:date, :time)
    @hotels = @trip.hotels.order(:check_in)
    

    if params[:hotel_query].present?
      query = params[:hotel_query].titleize
      @potential_hotels = [
        OpenStruct.new(id: 101, name: "Grand #{query} Hotel", address: "Centrum, #{query}", price_per_night: rand(300..600), rating: 4.8, image: "https://images.unsplash.com/photo-1566073771259-6a8506099945?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"),
        OpenStruct.new(id: 102, name: "#{query} City Plaza", address: "Rynek Główny, #{query}", price_per_night: rand(200..450), rating: 4.5, image: "https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"),
        OpenStruct.new(id: 103, name: "The #{query} View", address: "Nad rzeką, #{query}", price_per_night: rand(500..900), rating: 4.9, image: "https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"),
        OpenStruct.new(id: 104, name: "Royal #{query} Inn", address: "Stare Miasto, #{query}", price_per_night: rand(250..500), rating: 4.6, image: "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80")
      ]
    else
      @potential_hotels = []
    end

    # Calculate days array
    @days = (@trip.start_date..@trip.end_date).to_a
    
  
    @activity_budget = @trip.activities.sum(:cost)
    @hotel_budget = @trip.hotels.sum { |h| h.price_per_night * (h.check_out - h.check_in).to_i }
   
    @total_nights = @trip.hotels.sum { |h| (h.check_out - h.check_in).to_i }

    @total_budget = @activity_budget + @hotel_budget


    @reviews = @trip.reviews.includes(:user).order(created_at: :desc)
    @user_review = @reviews.find_by(user: current_user)
  end


  def new
    @trip = Trip.new
  end

 
  def edit
  end

  
  def create
    @trip = current_user.trips.build(trip_params)

    respond_to do |format|
      if @trip.save
        format.html { redirect_to @trip, notice: "Trip was successfully created." }
        format.json { render :show, status: :created, location: @trip }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @trip.errors, status: :unprocessable_entity }
      end
    end
  end


  def update
    respond_to do |format|
      if @trip.update(trip_params)
        format.html { redirect_to @trip, notice: "Trip was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @trip }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @trip.errors, status: :unprocessable_entity }
      end
    end
  end

 
  def destroy
    @trip.destroy!

    respond_to do |format|
      format.html { redirect_to trips_path, notice: "Trip was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end


  def toggle_public
    @trip.update(public: !@trip.public)
    redirect_to @trip, notice: "Wycieczka jest teraz #{@trip.public ? 'publiczna' : 'prywatna'}."
  end

 
  def clone
   
    new_trip = @trip.dup
    new_trip.user = current_user
    new_trip.public = false 

    if new_trip.save
     
      @trip.activities.each do |activity|
        new_activity = activity.dup
        new_activity.trip = new_trip
        new_activity.save
      end

    
      @trip.hotels.each do |hotel|
        new_hotel = hotel.dup
        new_hotel.trip = new_trip
        new_hotel.save
      end

      redirect_to new_trip, notice: 'Wycieczka została skopiowana do Twojego planera!'
    else
      redirect_to discover_path, alert: 'Nie udało się skopiować wycieczki.'
    end
  end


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

  private
    
    def set_trip
     
      @trip = Trip.find(params.expect(:id))
      

      unless @trip.user == current_user || @trip.public
        redirect_to trips_path, alert: 'Nie masz dostępu do tej wycieczki.'
      end
    end

    def set_trip_for_clone
      
      @trip = Trip.find(params[:id])
      unless @trip.public
        redirect_to discover_path, alert: 'Ta wycieczka nie jest publiczna.'
      end
    end

    def require_ownership
     
      unless @trip.user == current_user
        redirect_to @trip, alert: 'Nie możesz edytować cudzej wycieczki.'
      end
    end

    
    def trip_params
      params.expect(trip: [ :destination, :start_date, :end_date, :budget, :people_count ])
    end
end
