class Culture < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :description, presence: true

  scope :by_strong_value, ->(value) { where("strong_values @> ?", [value]) }
  scope :by_geographic_region, ->(region) { where("geographic_regions @> ?", [region]) }
  scope :by_economic_activity, ->(activity) { where("economic_activities @> ?", [activity]) }
  scope :by_social_structure, ->(structure) { where("social_structures @> ?", [structure]) }

  def has_strong_value?(value)
    strong_values.include?(value)
  end

  def has_stereotype?(stereotype)
    stereotypes.include?(stereotype)
  end

  def found_in_region?(region)
    geographic_regions.include?(region)
  end

  def has_lifestyle?(lifestyle)
    lifestyle_description&.include?(lifestyle)
  end

  def practices_economic_activity?(activity)
    economic_activities.include?(activity)
  end

  def has_social_structure?(structure)
    social_structures.include?(structure)
  end

  def has_religious_belief?(belief)
    religious_beliefs.include?(belief)
  end

  def has_unique_characteristic?(characteristic)
    unique_characteristics.include?(characteristic)
  end

  def has_relationship_with?(other_culture)
    relationships_with_others.include?(other_culture)
  end

  def self.with_strong_value(value)
    where("strong_values @> ?", [value])
  end

  def self.from_geographic_region(region)
    where("geographic_regions @> ?", [region])
  end

  def self.with_economic_activity(activity)
    where("economic_activities @> ?", [activity])
  end

  def self.with_social_structure(structure)
    where("social_structures @> ?", [structure])
  end

  def self.with_religious_belief(belief)
    where("religious_beliefs @> ?", [belief])
  end

  def self.with_unique_characteristic(characteristic)
    where("unique_characteristics @> ?", [characteristic])
  end
end
