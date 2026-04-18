class CreateFines < ActiveRecord::Migration[8.1]
  def change
    create_table :fines do |t|
      t.string :reason, null: false
      t.string :place, null: false
      t.datetime :time_of_issue, null: false
      t.decimal :amount, null: false, precision: 10, scale: 2
      t.string :payment_status, default: 'unpaid'
      t.decimal :penalty_amount, precision: 10, scale: 2, default: 0
      t.integer :vehicle_id, null: false

      t.timestamps
    end
    
    add_foreign_key :fines, :vehicles
  end
end
