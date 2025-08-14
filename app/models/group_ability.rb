class GroupAbility < ApplicationRecord
  validates :group_id, presence: true, uniqueness: { scope: :ability_id }
  validates :ability_id, presence: true
  
  belongs_to :group
  belongs_to :ability
end
