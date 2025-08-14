class CharacterBond < ApplicationRecord
  validates :character, presence: true
  validates :bond, presence: true
  validates :chapter, presence: true, inclusion: { in: [1, 2, 3] }
  validates :current_xp, numericality: { greater_than_or_equal_to: 0 }
  validates :current_effort, numericality: { greater_than_or_equal_to: 0 }
  validates :current_strain, numericality: { greater_than_or_equal_to: 0 }
  validates :character_id, uniqueness: { scope: :bond_id }
  
  belongs_to :character
  belongs_to :bond
  
  scope :by_chapter, ->(chapter) { where(chapter: chapter) }
  scope :by_xp_range, ->(min, max) { where(current_xp: min..max) }
  scope :ready_for_advancement, -> { where("current_xp >= ?", 15) }
  
  def action_ratings_hash
    return {} if action_ratings.blank?
    action_ratings.is_a?(Hash) ? action_ratings : JSON.parse(action_ratings)
  end
  
  def set_action_rating(action, rating)
    ratings = action_ratings_hash
    ratings[action] = rating
    update(action_ratings: ratings)
  end
  
  def get_action_rating(action)
    ratings = action_ratings_hash
    base_rating = ratings[action] || 0
    
    if bond.has_action_bonus?(action)
      base_rating += 2
    end
    
    base_rating
  end
  
  def max_effort
    bond.base_effort
  end
  
  def max_strain
    bond.base_strain
  end
  
  def can_spend_effort?(amount = 1)
    current_effort >= amount
  end
  
  def spend_effort(amount = 1)
    return false unless can_spend_effort?(amount)
    update(current_effort: current_effort - amount)
  end
  
  def can_take_strain?(amount = 1)
    current_strain + amount <= max_strain
  end
  
  def take_strain(amount = 1)
    return false unless can_take_strain?(amount)
    update(current_strain: current_strain + amount)
  end
  
  def heal_strain(amount = 1)
    new_strain = [current_strain - amount, 0].max
    update(current_strain: new_strain)
  end
  
  def gain_xp(amount = 1)
    update(current_xp: current_xp + amount)
  end
  
  def can_advance_chapter?
    bond.can_advance_to_chapter?(self)
  end
  
  def advance_chapter!
    return false unless can_advance_chapter?
    
    new_chapter = chapter + 1
    update(chapter: new_chapter)
    
    update(current_effort: max_effort, current_strain: 0)
  end
  
  
  def burden_progress(burden_size)
    case burden_size
    when 4 then burden_4_progress
    when 6 then burden_6_progress
    when 10 then burden_10_progress
    else 0
    end
  end
  
  def burden_segments(burden_size)
    case burden_size
    when 4 then bond.burden_4_segments
    when 6 then bond.burden_6_segments
    when 10 then bond.burden_10_segments
    else 0
    end
  end
  
  def burden_complete?(burden_size)
    burden_progress(burden_size) >= burden_segments(burden_size)
  end
  
  def tick_burden(burden_size, amount = 1)
    case burden_size
    when 4 then update(burden_4_progress: burden_4_progress + amount)
    when 6 then update(burden_6_progress: burden_6_progress + amount)
    when 10 then update(burden_10_progress: burden_10_progress + amount)
    end
  end
  
  def heal_burden(burden_size, amount = 1)
    case burden_size
    when 4 then update(burden_4_progress: [burden_4_progress - amount, 0].max)
    when 6 then update(burden_6_progress: [burden_6_progress - amount, 0].max)
    when 10 then update(burden_10_progress: [burden_10_progress - amount, 0].max)
    end
  end
  
  def ambition_progress(ambition_size)
    case ambition_size
    when 4 then ambition_4_progress
    when 6 then ambition_6_progress
    when 10 then ambition_10_progress
    else 0
    end
  end
  
  def ambition_segments(ambition_size)
    case ambition_size
    when 4 then bond.ambition_4_segments
    when 6 then bond.ambition_6_segments
    when 10 then bond.ambition_10_segments
    else 0
    end
  end
  
  def ambition_complete?(ambition_size)
    ambition_progress(ambition_size) >= ambition_segments(ambition_size)
  end
  
  def tick_ambition(ambition_size, amount = 1)
    case ambition_size
    when 4 then update(ambition_4_progress: ambition_4_progress + amount)
    when 6 then update(ambition_6_progress: ambition_6_progress + amount)
    when 10 then update(ambition_10_progress: ambition_10_progress + amount)
    end
  end
  
  def available_powers
    bond.available_powers_at_chapter(chapter)
  end
  
  def unlocked_powers_list
    unlocked_powers || []
  end
  
  def unlock_power(power_name)
    return false if unlocked_powers_list.include?(power_name)
    
    power = bond.bond_powers.find_by(name: power_name)
    return false unless power&.available_at_chapter?(chapter)
    
    new_powers = unlocked_powers_list + [power_name]
    update(unlocked_powers: new_powers)
  end
  
  def has_power?(power_name)
    unlocked_powers_list.include?(power_name)
  end
  
  def progress_summary
    {
      chapter: chapter,
      xp: "#{current_xp}/#{bond.xp_target}",
      effort: "#{current_effort}/#{max_effort}",
      strain: "#{current_strain}/#{max_strain}",
      burdens: {
        4 => "#{burden_4_progress}/#{bond.burden_4_segments}",
        6 => "#{burden_6_progress}/#{bond.burden_6_segments}",
        10 => "#{burden_10_progress}/#{bond.burden_10_segments}"
      },
      ambitions: {
        4 => "#{ambition_4_progress}/#{bond.ambition_4_segments}",
        6 => "#{ambition_6_progress}/#{bond.ambition_6_segments}",
        10 => "#{ambition_10_progress}/#{bond.ambition_10_segments}"
      },
      powers_unlocked: unlocked_powers_list.count,
      can_advance: can_advance_chapter?
    }
  end
end

