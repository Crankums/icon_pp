class CreateJobTraits < ActiveRecord::Migration[7.1]
  def change
    create_table :job_traits do |t|
      t.references :job, null: false, foreign_key: true
      t.references :trait, null: false, foreign_key: true
      t.timestamps
    end
    
  end
end
