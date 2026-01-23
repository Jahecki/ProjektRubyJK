json.extract! trip, :id, :destination, :start_date, :end_date, :budget, :created_at, :updated_at
json.url trip_url(trip, format: :json)
