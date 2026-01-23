class CreateActivities < ActiveRecord::Migration[8.1]
  def change
    create_table :activities do |t|
      t.references :trip, null: false, foreign_key: true
      t.date :date
      t.string :time
      t.string :description
      t.decimal :cost

      t.timestamps
    end
  end
end
