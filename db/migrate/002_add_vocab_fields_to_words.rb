class AddVocabFieldsToWords < ActiveRecord::Migration[7.0]
  def change
    add_column :words, :notes, :text
    add_column :words, :date_added, :date
    add_column :words, :frequency, :string
  end
end
