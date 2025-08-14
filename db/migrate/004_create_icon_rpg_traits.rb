class CreateIconRpgTraits < ActiveRecord::Migration[7.1]
  def change
    create_table :traits do |t|
      t.string :name, null: false
      t.string :trait_type, null: false # passive, conditional, reactive
      t.text :description
      t.string :effects, array: true, default: [] # Array of effect types this trait provides
      t.text :activation_condition # When/how this trait activates
      t.text :benefit_description # What benefit this trait provides
      
      t.timestamps
    end

  end
end

