class CreateIconRpgCharacterBonds < ActiveRecord::Migration[7.1]
  def change
    create_table :character_bonds do |t|
      t.references :character, null: false, foreign_key: true
      t.references :bond, null: false, foreign_key: true
      t.integer :chapter, default: 1
      t.integer :current_xp, default: 0
      t.integer :current_effort, default: 3
      t.integer :current_strain, default: 0
      t.integer :burden_4_progress, default: 0
      t.integer :burden_6_progress, default: 0
      t.integer :burden_10_progress, default: 0
      t.integer :ambition_4_progress, default: 0
      t.integer :ambition_6_progress, default: 0
      t.integer :ambition_10_progress, default: 0
      t.text :action_ratings, default: "{}" # JSONB for action ratings
      t.text :unlocked_powers, array: true, default: []
      t.text :active_gear
      t.text :notes
      t.timestamps
    end

  end
end

