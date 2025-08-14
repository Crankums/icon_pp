class CreateGroupTraits < ActiveRecord::Migration[7.1]
  def change
    create_table :group_traits do |t|
      t.references :group, null: false, foreign_key: true
      t.references :trait, null: false, foreign_key: true
      t.timestamps
    end
    
    add_index :group_traits, [:group_id, :trait_id], unique: true
  end
end
