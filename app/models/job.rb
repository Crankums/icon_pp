class Job < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :group_id, presence: true
  validates :chapter, presence: true, inclusion: { in: [1, 2, 3] }
  
  belongs_to :group
  has_many :job_abilities, dependent: :destroy
  has_many :abilities, through: :job_abilities
  has_many :job_traits, dependent: :destroy
  has_many :traits, through: :job_traits
  
  scope :by_chapter, ->(chapter) { where(chapter: chapter) }
  scope :chapter_1, -> { where(chapter: 1) }
  scope :chapter_2, -> { where(chapter: 2) }
  scope :chapter_3, -> { where(chapter: 3) }
  scope :by_group, ->(group_name) { joins(:group).where(groups: { name: group_name }) }
  
  def has_ability?(ability_name)
    abilities.exists?(name: ability_name)
  end
  
  def has_trait?(trait_name)
    traits.exists?(name: trait_name)
  end
  
  def chapter_name
    case chapter
    when 1 then "Chapter 1"
    when 2 then "Chapter 2"
    when 3 then "Chapter 3"
    else "Unknown"
    end
  end
  
  def limit_break?
    limit_break_name.present?
  end
  
  def ultimate?
    ultimate_name.present?
  end
  
  def self.with_ability(ability_name)
    joins(:abilities).where(abilities: { name: ability_name })
  end
  
  def self.with_trait(trait_name)
    joins(:traits).where(traits: { name: trait_name })
  end
end

