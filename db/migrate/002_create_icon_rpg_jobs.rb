class CreateIconRpgJobs < ActiveRecord::Migration[7.1]
  def change
    # Create jobs table (specialized roles within groups)
    create_table :jobs do |t|
      t.string :name, null: false
      t.references :group, null: false, foreign_key: true
      t.text :description
      t.string :subtitle 
      t.integer :chapter, null: false # 1, 2, or 3
      t.text :playstyle_description
      t.text :relevant_rules
      
      t.string :limit_break_name
      t.text :limit_break_description
      t.text :limit_break_effect
      t.string :ultimate_name
      t.text :ultimate_description
      t.text :ultimate_effect
      
      t.jsonb :job_traits, default: {} 
      
      t.timestamps
    end
  end
end

