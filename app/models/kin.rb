class Kin < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :description, presence: true

  scope :by_habitat, ->(habitat) { where("habitat_preferences @> ?", [habitat]) }
  scope :by_occupation, ->(occupation) { where("occupations @> ?", [occupation]) }
  scope :by_physical_trait, ->(trait) { where("physical_traits @> ?", [trait]) }
  scope :by_cultural_background, ->(background) { where("cultural_backgrounds @> ?", [background]) }

  def has_alternate_name?(name)
    alternate_names.include?(name)
  end

  def has_physical_trait?(trait)
    physical_traits.include?(trait)
  end

  def has_cultural_background?(background)
    cultural_backgrounds.include?(background)
  end

  def has_special_ability?(ability)
    special_abilities.include?(ability)
  end

  def prefers_habitat?(habitat)
    habitat_preferences.include?(habitat)
  end

  def common_occupation?(occupation)
    occupations.include?(occupation)
  end

  def has_religious_belief?(belief)
    religious_beliefs.include?(belief)
  end

  def belongs_to_clan?(clan)
    clans_families.include?(clan)
  end

  def has_relationship_with?(other_kin)
    relationships.include?(other_kin)
  end

  def has_stereotype?(stereotype)
    stereotypes.include?(stereotype)
  end

  def has_unique_characteristic?(characteristic)
    unique_characteristics.include?(characteristic)
  end

  def self.with_physical_trait(trait)
    where("physical_traits @> ?", [trait])
  end

  def self.from_habitat(habitat)
    where("habitat_preferences @> ?", [habitat])
  end

  def self.with_occupation(occupation)
    where("occupations @> ?", [occupation])
  end

  def self.with_cultural_background(background)
    where("cultural_backgrounds @> ?", [background])
  end

  def self.with_special_ability(ability)
    where("special_abilities @> ?", [ability])
  end

  def self.from_clan(clan)
    where("clans_families @> ?", [clan])
  end

  def self.with_religious_belief(belief)
    where("religious_beliefs @> ?", [belief])
  end
end
