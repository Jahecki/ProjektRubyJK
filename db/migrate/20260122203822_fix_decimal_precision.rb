class FixDecimalPrecision < ActiveRecord::Migration[8.1]
  def change
    change_column :activities, :cost, :decimal, precision: 10, scale: 2
    change_column :trips, :budget, :decimal, precision: 10, scale: 2
    change_column :hotels, :price_per_night, :decimal, precision: 10, scale: 2
  end
end
