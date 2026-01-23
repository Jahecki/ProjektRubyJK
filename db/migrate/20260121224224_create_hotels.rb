class CreateHotels < ActiveRecord::Migration[8.1]
  def change
    create_table :hotels do |t|
      t.references :trip, null: false, foreign_key: true
      t.string :name
      t.string :address
      t.decimal :price_per_night
      t.date :check_in
      t.date :check_out

      t.timestamps
    end
  end
end
