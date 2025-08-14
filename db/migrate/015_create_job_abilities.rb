class CreateJobAbilities < ActiveRecord::Migration[7.1]
  def change
    create_table :job_abilities do |t|
      t.references :job, null: false, foreign_key: true
      t.references :ability, null: false, foreign_key: true
      t.timestamps
    end
    
  end
end
