class CreateIconRpgKins < ActiveRecord::Migration[7.1]
  def change
    create_table :kins do |t|
      t.string :name, null: false
      t.text :description
  
      t.timestamps
    end
  end
end

