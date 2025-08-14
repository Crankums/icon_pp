class BondGear < ApplicationRecord
  validates :name, presence: true
  validates :gear_type, presence: true
  validates :bond, presence: true
  
  belongs_to :bond
  
  scope :by_type, ->(type) { where(gear_type: type) }
  scope :adventurer_gear, -> { where(gear_type: 'adventurer') }
  scope :specialized_gear, -> { where(gear_type: 'specialized') }
  scope :custom_gear, -> { where(is_custom: true) }
  scope :non_custom_gear, -> { where(is_custom: false) }
  
  def is_adventurer_gear?
    gear_type == 'adventurer'
  end
  
  def is_specialized_gear?
    gear_type == 'specialized'
  end
  
  def is_custom_gear?
    is_custom
  end
  
  def contents_list
    contents.join(', ')
  end
  
  def gear_summary
    summary = "#{name} (#{gear_type})"
    summary += " - Custom (#{custom_item_count} items)" if is_custom_gear?
    summary += " - #{contents.count} items"
    summary
  end
  
  def can_customize?
    is_custom_gear?
  end
  
  def custom_items_available
    return 0 unless is_custom_gear?
    custom_item_count || 0
  end
  
  def gear_description
    desc = description || name
    desc += "\n\nContents: #{contents_list}" unless contents.empty?
    desc += "\n\nSpecial Properties: #{special_properties}" if special_properties.present?
    desc
  end
end

