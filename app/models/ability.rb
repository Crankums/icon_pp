class Ability < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :action_cost, presence: true, inclusion: { in: [0, 1, 2] }
  validates :chapter, presence: true, inclusion: { in: [1, 2, 3] }
  
  has_many :job_abilities, dependent: :destroy
  has_many :jobs, through: :job_abilities
  
  scope :by_chapter, ->(chapter) { where(chapter: chapter) }
  scope :chapter_1, -> { where(chapter: 1) }
  scope :chapter_2, -> { where(chapter: 2) }
  scope :chapter_3, -> { where(chapter: 3) }
  scope :by_action_cost, ->(cost) { where(action_cost: cost) }
  scope :free_actions, -> { where(action_cost: 0) }
  scope :one_action, -> { where(action_cost: 1) }
  scope :two_actions, -> { where(action_cost: 2) }
  
  def free_action?
    action_cost == 0
  end
  
  def one_action?
    action_cost == 1
  end
  
  def two_actions?
    action_cost == 2
  end
  
  def has_talent?(talent_level)
    case talent_level
    when 1 then talent_1.present?
    when 2 then talent_2.present?
    else false
    end
  end
  
  def has_mastery?
    mastery_name.present?
  end
  
  def has_collide?
    collide_effect.present?
  end
  
  def has_heroic?
    heroic_effect.present?
  end
  
  def self.with_talent(talent_level)
    case talent_level
    when 1 then where.not(talent_1: [nil, ""])
    when 2 then where.not(talent_2: [nil, ""])
    else none
    end
  end
  
  def self.with_mastery
    where.not(mastery_name: [nil, ""])
  end
  
  def self.with_collide
    where.not(collide_effect: [nil, ""])
  end
  
  def self.with_heroic
    where.not(heroic_effect: [nil, ""])
  end
end

