class CreateWords < ActiveRecord::Migration[7.0]
  def change
    create_table :words do |t|
      t.string :spanish, null: false
      t.string :english
      t.string :source_page
      t.timestamps
    end

    add_index :words, :spanish, unique: true
  end
end
