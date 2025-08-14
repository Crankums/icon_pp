class GroupTrait < ApplicationRecord
  validates :group_id, presence: true, uniqueness: { scope: :trait_id }
  validates :trait_id, presence: true
  
  belongs_to :group
  belongs_to :trait
end
