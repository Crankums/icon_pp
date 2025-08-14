class CreateGroupAbilities < ActiveRecord::Migration[7.1]
  def change
    create_table :group_abilities do |t|
      t.references :group, null: false, foreign_key: true
      t.references :ability, null: false, foreign_key: true
      t.timestamps
    end
    
    add_index :group_abilities, [:group_id, :ability_id], unique: true
  end
end
