class CreateIconRpgBondGear < ActiveRecord::Migration[7.1]
  def change
    create_table :bond_gear do |t|
      t.references :bond, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.string :gear_type # adventurer, specialized, custom
      t.text :contents, array: true, default: []
      t.text :special_properties
      t.boolean :is_custom, default: false
      t.integer :custom_item_count
      t.timestamps
    end
    
  end
end
