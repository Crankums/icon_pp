class JobTrait < ApplicationRecord
  validates :job_id, presence: true, uniqueness: { scope: :trait_id }
  validates :trait_id, presence: true
  
  belongs_to :job
  belongs_to :trait
end

