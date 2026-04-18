# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_02_10_140000) do
  create_table "fines", force: :cascade do |t|
    t.decimal "amount", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.string "payment_status", default: "unpaid"
    t.decimal "penalty_amount", precision: 10, scale: 2, default: "0.0"
    t.string "place", null: false
    t.string "reason", null: false
    t.datetime "time_of_issue", null: false
    t.datetime "updated_at", null: false
    t.integer "vehicle_id", null: false
  end

  create_table "notifications", force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.boolean "published", default: false
    t.string "subject", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date_of_birth"
    t.string "email", null: false
    t.string "name", null: false
    t.string "national_id"
    t.string "password_digest", null: false
    t.string "phone"
    t.string "provider"
    t.string "role"
    t.string "surname", null: false
    t.string "uid"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["provider", "uid"], name: "index_users_on_provider_and_uid", unique: true
  end

  create_table "vehicles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "make"
    t.string "plate_number", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.string "vehicle_type"
    t.integer "year"
    t.index ["plate_number"], name: "index_vehicles_on_plate_number", unique: true
  end

  add_foreign_key "fines", "vehicles"
  add_foreign_key "vehicles", "users"
end
