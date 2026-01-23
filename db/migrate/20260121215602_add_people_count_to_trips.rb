class AddPeopleCountToTrips < ActiveRecord::Migration[8.1]
  def change
    add_column :trips, :people_count, :integer
  end
end
