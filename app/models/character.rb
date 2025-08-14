class Character < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :kin_id, presence: true
  validates :culture_id, presence: true
  validates :job_id, presence: true

  belongs_to :kin
  belongs_to :culture
  belongs_to :job
  
  has_one :character_bond, dependent: :destroy
  has_one :bond, through: :character_bond

  scope :by_kin, ->(kin_name) { joins(:kin).where(kins: { name: kin_name }) }
  scope :by_culture, ->(culture_name) { joins(:culture).where(cultures: { name: culture_name }) }
  scope :by_job, ->(job_name) { joins(:job).where(jobs: { name: job_name }) }
  scope :by_group, ->(group_name) { joins(job: :group).where(groups: { name: group_name }) }
  scope :by_chapter, ->(chapter) { joins(:job).where(jobs: { chapter: chapter }) }

  def group_name
    job.group.name
  end

  def chapter_name
    job.chapter_name
  end

  def kin_physical_traits
    kin.description
  end

  def culture_strong_values
    culture.description
  end

  def job_abilities
    job.abilities
  end

  def job_traits
    job.traits
  end

  def has_job_ability?(ability_name)
    job.has_ability?(ability_name)
  end

  def has_job_trait?(trait_name)
    job.has_trait?(trait_name)
  end

  def has_limit_break?
    job.limit_break?
  end

  def has_ultimate?
    job.ultimate?
  end

  def build_character_summary
    {
      name: name,
      kin: kin.name,
      culture: culture.name,
      job: job.name,
      group: group_name,
      chapter: chapter_name,
      physical_traits: kin_physical_traits,
      cultural_values: culture_strong_values,
      abilities: job_abilities.pluck(:name),
      traits: job_traits.pluck(:name)
    }
  end

  def character_mechanical_summary
    {
      kin_description: kin.description,
      culture_description: culture.description,
      job_description: job.description,
      notes: notes
    }
  end
  
  def has_bond?
    character_bond.present?
  end
  
  def bond_name
    bond&.name || 'None'
  end
  
  def bond_chapter
    character_bond&.chapter || 0
  end
  
  def bond_xp
    character_bond&.current_xp || 0
  end
  
  def bond_effort
    character_bond&.current_effort || 0
  end
  
  def bond_strain
    character_bond&.current_strain || 0
  end
  
  def bond_progress_summary
    return nil unless has_bond?
    character_bond.progress_summary
  end
  
  def bond_action_rating(action)
    return 0 unless has_bond?
    character_bond.get_action_rating(action)
  end
  
  def can_use_bond_power?(power_name)
    return false unless has_bond?
    character_bond.has_power?(power_name)
  end
  
  def available_bond_powers
    return [] unless has_bond?
    character_bond.available_powers
  end

  def self.with_kin_trait(trait)
    joins(:kin).where("kins.physical_traits @> ?", [trait])
  end

  def self.with_culture_value(value)
    joins(:culture).where("cultures.strong_values @> ?", [value])
  end

  def self.with_job_ability(ability_name)
    joins(job: :abilities).where(abilities: { name: ability_name })
  end

  def self.with_job_trait(trait_name)
    joins(job: :traits).where(traits: { name: trait_name })
  end

  def self.from_geographic_region(region)
    joins(:culture).where("cultures.geographic_regions @> ?", [region])
  end

  def self.with_complexity(complexity)
    joins(job: :group).where(groups: { complexity: complexity })
  end
end
