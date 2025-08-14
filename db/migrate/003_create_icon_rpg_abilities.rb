class CreateIconRpgAbilities < ActiveRecord::Migration[7.1]
  def change
    create_table :abilities do |t|
      t.string :name, null: false
      t.integer :action_cost, null: false, default: 1 # 0, 1, or 2 actions
      t.integer :chapter, null: false # 1, 2, or 3
      t.text :description
      
      t.string :ability_type 
      t.string :keywords, array: true, default: [] 
      t.string :area_effect
      t.integer :area_size
    
      t.string :attack_type
      t.string :damage_formula 
      t.text :attack_effect
      t.text :miss_effect

      t.text :effect
      t.text :collide_effect
      t.text :heroic_effect
      
      t.text :talent_1
      t.text :talent_2
      t.string :mastery_name
      t.text :mastery_effect
      
      t.text :trigger_condition # For interrupts
      t.text :stance_effect # For stance abilities
      t.text :aura_effect # For aura abilities
      
      t.timestamps
    end

  end
end

