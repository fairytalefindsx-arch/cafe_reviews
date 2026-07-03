class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.string :name
      t.string :location
      t.date :visited_on
      t.string :ordering_method

      # Servicescape & Sensory
      t.integer :smell
      t.integer :noise_level
      t.integer :acoustic_quality
      t.integer :lighting
      t.integer :temperature
      t.integer :music
      t.integer :nd_friendliness

      # Layout & Space
      t.integer :indoor_capacity
      t.integer :outdoor_capacity
      t.integer :table_spacing
      t.integer :accessibility
      t.integer :kitchen_visibility
      t.integer :layout_clarity

      # Ordering & Service
      t.integer :time_to_serve
      t.integer :staff_demeanour
      t.integer :menu_clarity

      # Food & Drink
      t.integer :value_for_money
      t.integer :kids_options
      t.integer :dietary_options
      t.integer :hot_drinks
      t.integer :cold_drinks

      # Aesthetic & Brand
      t.integer :decor_coherence
      t.integer :tableware
      t.integer :memorable_details
      t.integer :tiktok_worthiness

      # Notes
      t.text :best_thing
      t.text :worst_thing
      t.text :roll_with_it_notes
      t.text :tiktok_hook

      # Pricing
      t.string :price_item_1
      t.string :price_1
      t.string :price_item_2
      t.string :price_2
      t.string :price_item_3
      t.string :price_3
      t.string :price_item_4
      t.string :price_4
      t.string :price_item_5
      t.string :price_5
      t.string :price_item_6
      t.string :price_6

      # Overall
      t.integer :overall_rating
      t.string :would_return

      t.timestamps
    end
  end
end
