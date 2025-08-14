class Trait < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :trait_type, presence: true, inclusion: { in: %w[passive conditional reactive] }
  
  has_many :job_traits, dependent: :destroy
  has_many :jobs, through: :job_traits
  
  scope :by_type, ->(type) { where(trait_type: type) }
  scope :passive, -> { where(trait_type: 'passive') }
  scope :conditional, -> { where(trait_type: 'conditional') }
  scope :reactive, -> { where(trait_type: 'reactive') }
  
  def passive?
    trait_type == 'passive'
  end
  
  def conditional?
    trait_type == 'conditional'
  end
  
  def reactive?
    trait_type == 'reactive'
  end
  
  def self.with_effect(effect_type)
    where("effects @> ?", [effect_type])
  end
end

