class CreateIconRpgCultures < ActiveRecord::Migration[7.1]
  def change
    create_table :cultures do |t|
      t.string :name, null: false
      t.text :description
      t.string :strong_values, array: true, default: [] 
  
      t.timestamps
    end
  end
end

