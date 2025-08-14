class Group < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :complexity, presence: true, inclusion: { in: %w[Low Medium High] }
  
  has_many :group_abilities, dependent: :destroy
  has_many :abilities, through: :group_abilities
  
  has_many :group_traits, dependent: :destroy
  has_many :traits, through: :group_traits
  
  scope :by_complexity, ->(complexity) { where(complexity: complexity) }
  scope :low_complexity, -> { where(complexity: 'Low') }
  scope :medium_complexity, -> { where(complexity: 'Medium') }
  scope :high_complexity, -> { where(complexity: 'High') }
  
  def has_trait?(trait_name)
    traits.exists?(name: trait_name)
  end
  
  def has_ability?(ability_name)
    abilities.exists?(name: ability_name)
  end
  
  def strong_against?(foe_type)
    strengths.include?(foe_type)
  end
  
  def weak_against?(foe_type)
    weaknesses.include?(foe_type)
  end
  
  def has_special_mechanic?(mechanic_name)
    special_mechanics.include?(mechanic_name)
  end
  
  def has_gambit?
    gambit_description.present?
  end
  
  def specializes_in_status?(status_name)
    status_specializations.include?(status_name)
  end
  
  def status_rule(status_name)
    status_rules[status_name.to_s]
  end
  
  def has_effect?(effect_name)
    other_effects.include?(effect_name)
  end
  
  def effect_rule(effect_name)
    effect_rules[effect_name.to_s]
  end
  
  def self.strong_against(foe_type)
    where("strengths @> ?", [foe_type])
  end
  
  def self.weak_against(foe_type)
    where("weaknesses @> ?", [foe_type])
  end
  
  def self.with_special_mechanic(mechanic)
    where("special_mechanics @> ?", [mechanic])
  end
  
  def self.specializing_in_status(status)
    where("status_specializations @> ?", [status])
  end
  
  def self.with_effect(effect)
    where("other_effects @> ?", [effect])
  end
end
