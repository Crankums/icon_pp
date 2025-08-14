class BondPower < ApplicationRecord
  validates :name, presence: true
  validates :description, presence: true
  validates :chapter, presence: true, inclusion: { in: [1, 2, 3] }
  validates :bond, presence: true
  
  belongs_to :bond
  
  scope :by_chapter, ->(chapter) { where(chapter: chapter) }
  scope :by_power_type, ->(type) { where(power_type: type) }
  scope :gambits, -> { where(is_gambit: true) }
  scope :non_gambits, -> { where(is_gambit: false) }
  scope :session_powers, -> { where("uses_per_session > 0") }
  scope :passive_powers, -> { where("uses_per_session IS NULL OR uses_per_session = 0") }
  
  def available_at_chapter?(character_chapter)
    character_chapter >= chapter
  end
  
  def can_use_in_session?(uses_remaining)
    return true if uses_per_session.nil? || uses_per_session == 0
    uses_remaining > 0
  end
  
  def is_session_power?
    uses_per_session && uses_per_session > 0
  end
  
  def is_passive_power?
    !is_session_power?
  end
  
  def chapter_progression_text
    return description if chapter_progression.empty?
    
    progression = chapter_progression.map.with_index do |text, index|
      chapter_num = index + 1
      "Chapter #{chapter_num}: #{text}"
    end.join("\n")
    
    "#{description}\n\nChapter Progression:\n#{progression}"
  end
  
  def power_summary
    summary = "#{name} (#{power_type || 'passive'})"
    summary += " - #{uses_per_session}/session" if is_session_power?
    summary += " - Chapter #{chapter}"
    summary += " - GAMBIT" if is_gambit?
    summary
  end
  
  def activation_text
    return "Passive" if activation_condition.blank?
    activation_condition
  end
  
  def effect_summary
    return description if effect_description.blank?
    effect_description
  end
  
  def gambit_requirement_text
    return nil unless is_gambit?
    "Requires #{gambit_requirement} powers from this bond"
  end
end

