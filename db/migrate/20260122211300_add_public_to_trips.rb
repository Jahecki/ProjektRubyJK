class AddPublicToTrips < ActiveRecord::Migration[8.1]
  def change
    add_column :trips, :public, :boolean, default: false, null: false
    add_index :trips, :public
  end
end
