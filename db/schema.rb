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

ActiveRecord::Schema[8.1].define(version: 2026_07_03_140530) do
  create_table "reviews", force: :cascade do |t|
    t.integer "accessibility"
    t.integer "acoustic_quality"
    t.text "best_thing"
    t.integer "cold_drinks"
    t.datetime "created_at", null: false
    t.integer "decor_coherence"
    t.integer "dietary_options"
    t.integer "hot_drinks"
    t.integer "indoor_capacity"
    t.integer "kids_options"
    t.integer "kitchen_visibility"
    t.integer "layout_clarity"
    t.integer "lighting"
    t.string "location"
    t.integer "memorable_details"
    t.integer "menu_clarity"
    t.integer "music"
    t.string "name"
    t.integer "nd_friendliness"
    t.integer "noise_level"
    t.string "ordering_method"
    t.integer "outdoor_capacity"
    t.integer "overall_rating"
    t.string "price_1"
    t.string "price_2"
    t.string "price_3"
    t.string "price_4"
    t.string "price_5"
    t.string "price_6"
    t.string "price_item_1"
    t.string "price_item_2"
    t.string "price_item_3"
    t.string "price_item_4"
    t.string "price_item_5"
    t.string "price_item_6"
    t.text "roll_with_it_notes"
    t.integer "smell"
    t.integer "staff_demeanour"
    t.integer "table_spacing"
    t.integer "tableware"
    t.integer "temperature"
    t.text "tiktok_hook"
    t.integer "tiktok_worthiness"
    t.integer "time_to_serve"
    t.datetime "updated_at", null: false
    t.integer "value_for_money"
    t.date "visited_on"
    t.text "worst_thing"
    t.string "would_return"
  end
end
