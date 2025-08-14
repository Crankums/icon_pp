class CreateIconRpgCharacters < ActiveRecord::Migration[7.1]
  def change
    create_table :characters do |t|
      t.string :name, null: false
      t.references :kin, null: false, foreign_key: true
      t.references :culture, null: false, foreign_key: true
      t.references :job, null: false, foreign_key: true
      t.text :notes
      
      t.timestamps
    end

  end
end
