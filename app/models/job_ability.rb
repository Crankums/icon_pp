class JobAbility < ApplicationRecord
  validates :job_id, presence: true, uniqueness: { scope: :ability_id }
  validates :ability_id, presence: true
  
  belongs_to :job
  belongs_to :ability
end

