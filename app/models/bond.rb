class Bond < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :primary_action_bonus, presence: true
  validates :secondary_action_bonus, presence: true
  
  has_many :bond_powers, dependent: :destroy
  has_many :bond_gear, dependent: :destroy
  has_many :character_bonds, dependent: :destroy
  has_many :characters, through: :character_bonds
  
  scope :by_action_bonus, ->(action) { where("primary_action_bonus = ? OR secondary_action_bonus = ?", action, action) }
  scope :by_chapter, ->(chapter) { joins(:bond_powers).where(bond_powers: { chapter: chapter }).distinct }
  
  def action_bonuses
    [primary_action_bonus, secondary_action_bonus]
  end
  
  def has_action_bonus?(action)
    action_bonuses.include?(action)
  end
  
  def powers_by_chapter(chapter)
    bond_powers.where(chapter: chapter).order(:name)
  end
  
  def available_powers_at_chapter(chapter)
    bond_powers.where("chapter <= ?", chapter).order(:chapter, :name)
  end
  
  def gambit_powers
    bond_powers.where(is_gambit: true)
  end
  
  def gear_by_type(gear_type)
    bond_gear.where(gear_type: gear_type)
  end
  
  def custom_gear
    bond_gear.where(is_custom: true).first
  end
  
  def specialized_gear
    bond_gear.where(is_custom: false, gear_type: 'specialized')
  end
  
  def base_gear
    bond_gear.where(gear_type: 'adventurer').first
  end
  
  def can_advance_to_chapter?(character_bond)
    return false if character_bond.chapter >= 3
    return true if character_bond.chapter == 1 && character_bond.current_xp >= 15
    return true if character_bond.chapter == 2 && character_bond.current_xp >= 30
    false
  end
  
  def chapter_requirements
    {
      1 => { xp: 0, powers: 0 },
      2 => { xp: 15, powers: 4 },
      3 => { xp: 30, powers: 8 }
    }
  end
  
  def end_of_session_xp_conditions
    end_of_session_rules
  end
  
  def burden_segments
    {
      4 => burden_4_segments,
      6 => burden_6_segments,
      10 => burden_10_segments
    }
  end
  
  def ambition_segments
    {
      4 => ambition_4_segments,
      6 => ambition_6_segments,
      10 => ambition_10_segments
    }
  end
end
