class CreateIconRpgGroups < ActiveRecord::Migration[7.1]
  def change
    create_table :groups do |t|
      t.string :name, null: false
      t.text :description
      t.string :complexity, null: false
      t.text :strengths_description
      t.text :weaknesses_description
      t.string :strengths, array: true, default: [] 
      t.string :weaknesses, array: true, default: [] 
      t.string :special_mechanics, array: true, default: [] 
      t.text :gambit_description 
      
    
      t.integer :vit
      t.integer :hp 
      t.integer :defense
      t.integer :speed
      t.integer :dash 
      t.integer :fray_damage 
      t.string :damage_die 
      t.integer :basic_attack_range
      
      t.jsonb :class_traits, default: {}
      
      t.string :keywords, array: true, default: [] 
      t.string :core_abilities, array: true, default: [] 
      
      t.string :status_specializations, array: true, default: [] 
      t.jsonb :status_rules, default: {}
      
      t.string :other_effects, array: true, default: [] 
      t.jsonb :effect_rules, default: {} 
      
      t.timestamps
    end

    
  end
end
