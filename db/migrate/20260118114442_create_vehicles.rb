class CreateVehicles < ActiveRecord::Migration[8.1]
  def change
    create_table :vehicles do |t|
      t.string :plate_number, null: false
      t.string :vehicle_type
      t.string :make
      t.integer :year
      t.integer :user_id, null: false

      t.timestamps
    end
    
    add_index :vehicles, :plate_number, unique: true
    add_foreign_key :vehicles, :users
  end
end
