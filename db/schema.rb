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

ActiveRecord::Schema[7.1].define(version: 2024_01_01_000007) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "recommendations", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "wine_id", null: false
    t.float "score", default: 0.0
    t.string "reason"
    t.integer "rank"
    t.datetime "generated_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["generated_at"], name: "index_recommendations_on_generated_at"
    t.index ["user_id", "score"], name: "index_recommendations_on_user_id_and_score"
    t.index ["user_id", "wine_id"], name: "index_recommendations_on_user_id_and_wine_id", unique: true
    t.index ["user_id"], name: "index_recommendations_on_user_id"
    t.index ["wine_id"], name: "index_recommendations_on_wine_id"
  end

  create_table "reports", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "report_type", null: false
    t.text "description"
    t.string "file_path"
    t.string "status", default: "pending"
    t.datetime "generated_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["status"], name: "index_reports_on_status"
    t.index ["user_id", "created_at"], name: "index_reports_on_user_id_and_created_at"
    t.index ["user_id"], name: "index_reports_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", null: false
    t.string "encrypted_password", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "name"
    t.text "bio"
    t.jsonb "preferences", default: {"regions"=>[], "max_price"=>200, "min_rating"=>3.0, "grape_types"=>[], "flavor_profile"=>[]}
    t.string "location"
    t.float "latitude"
    t.float "longitude"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "admin", default: false, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "wine_routes", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "name"
    t.text "description"
    t.float "total_distance"
    t.integer "total_duration"
    t.string "route_data", limit: 5000
    t.jsonb "waypoints", default: []
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_wine_routes_on_created_at"
    t.index ["user_id"], name: "index_wine_routes_on_user_id"
  end

  create_table "wineries", force: :cascade do |t|
    t.string "name", null: false
    t.string "region"
    t.string "country"
    t.text "description"
    t.string "website"
    t.string "phone"
    t.string "email"
    t.string "address"
    t.float "latitude"
    t.float "longitude"
    t.string "image_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["latitude", "longitude"], name: "index_wineries_on_latitude_and_longitude"
    t.index ["name"], name: "index_wineries_on_name"
    t.index ["region"], name: "index_wineries_on_region"
  end

  create_table "wines", force: :cascade do |t|
    t.string "name", null: false
    t.string "grape_type"
    t.string "region"
    t.string "country"
    t.decimal "price", precision: 8, scale: 2
    t.float "rating", default: 0.0
    t.integer "review_count", default: 0
    t.text "description"
    t.jsonb "chemical_composition", default: {"acidity"=>0.0, "alcohol"=>0.0, "tannins"=>0.0, "residual_sugar"=>0.0}
    t.jsonb "flavor_notes", default: []
    t.string "vintage_year"
    t.string "producer"
    t.string "image_url"
    t.integer "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["grape_type"], name: "index_wines_on_grape_type"
    t.index ["name"], name: "index_wines_on_name"
    t.index ["price"], name: "index_wines_on_price"
    t.index ["rating"], name: "index_wines_on_rating"
    t.index ["region"], name: "index_wines_on_region"
    t.index ["user_id"], name: "index_wines_on_user_id"
  end

  add_foreign_key "recommendations", "users", on_delete: :cascade
  add_foreign_key "recommendations", "wines", on_delete: :cascade
  add_foreign_key "reports", "users", on_delete: :cascade
  add_foreign_key "wine_routes", "users", on_delete: :cascade
  add_foreign_key "wines", "users", on_delete: :nullify
end
