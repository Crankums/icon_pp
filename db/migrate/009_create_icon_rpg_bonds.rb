class CreateIconRpgBonds < ActiveRecord::Migration[7.1]
  def change
    create_table :bonds do |t|
      t.string :name, null: false
      t.text :description
      t.string :primary_action_bonus, null: false
      t.string :secondary_action_bonus, null: false
      t.text :ideals, array: true, default: []
      t.text :second_wind_description
      t.text :special_ability_description
      t.integer :base_effort, default: 3
      t.integer :base_strain, default: 5
      t.integer :burden_4_segments, default: 4
      t.integer :burden_6_segments, default: 6
      t.integer :burden_10_segments, default: 10
      t.integer :ambition_4_segments, default: 4
      t.integer :ambition_6_segments, default: 6
      t.integer :ambition_10_segments, default: 10
      t.integer :xp_target, default: 15
      t.text :end_of_session_rules, array: true, default: []
      t.timestamps
    end

  end
end

