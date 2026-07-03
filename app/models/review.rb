class Review < ApplicationRecord
  RATING_SECTIONS = {
    "Servicescape & Sensory" => %i[smell noise_level acoustic_quality lighting temperature music nd_friendliness],
    "Layout & Space" => %i[indoor_capacity outdoor_capacity table_spacing accessibility kitchen_visibility layout_clarity],
    "Ordering & Service" => %i[time_to_serve staff_demeanour menu_clarity],
    "Food & Drink" => %i[value_for_money kids_options dietary_options hot_drinks cold_drinks],
    "Aesthetic & Brand" => %i[decor_coherence tableware memorable_details tiktok_worthiness]
  }.freeze

  RATING_FIELDS = RATING_SECTIONS.values.flatten.freeze

  RATING_LABELS = {
    nd_friendliness: "ND friendliness",
    tiktok_worthiness: "TikTok-worthiness"
  }.freeze

  ORDERING_METHODS = ["QR table", "Counter", "Table service", "Buzzer", "Other"].freeze

  WOULD_RETURN_OPTIONS = %w[Yes No Maybe].freeze

  PRICE_PAIRS = (1..6).map { |i| [:"price_item_#{i}", :"price_#{i}"] }.freeze

  validates :name, :location, :visited_on, presence: true
  validates :overall_rating, presence: true, inclusion: { in: 1..10, allow_nil: true }
  validates :would_return, inclusion: { in: WOULD_RETURN_OPTIONS }, allow_blank: true

  RATING_FIELDS.each do |field|
    validates field, presence: true, inclusion: { in: 1..5, allow_nil: true }
  end

  def ordering_method=(value)
    value = value.reject(&:blank?).join(", ") if value.is_a?(Array)
    super(value)
  end

  def ordering_methods
    ordering_method.to_s.split(", ")
  end

  def self.rating_label(field)
    RATING_LABELS[field] || field.to_s.humanize
  end
end
