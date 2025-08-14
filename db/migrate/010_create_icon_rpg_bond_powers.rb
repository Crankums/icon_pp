class CreateIconRpgBondPowers < ActiveRecord::Migration[7.1]
  def change
    create_table :bond_powers do |t|
      t.references :bond, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.integer :chapter, null: false, default: 1
      t.string :power_type # session, passive, triggered, etc.
      t.integer :uses_per_session
      t.text :activation_condition
      t.text :effect_description
      t.text :chapter_progression, array: true, default: []
      t.text :special_mechanics
      t.boolean :is_gambit, default: false
      t.integer :gambit_requirement # number of powers required
      t.timestamps
    end

  end
end

