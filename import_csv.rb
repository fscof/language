require 'csv'
require_relative 'app'

path = ARGV[0] || 'spanish_vocab_list.csv'
imported = 0
skipped  = 0

CSV.foreach(path, headers: true) do |row|
  word = Word.new(
    spanish:    row['Word'],
    english:    row['Translation'],
    notes:      row['Notes'],
    date_added: row['Date Added'],
    frequency:  row['Frequency']
  )
  if word.save
    imported += 1
  else
    puts "Skipped '#{row['Word']}': #{word.errors.full_messages.join(', ')}"
    skipped += 1
  end
end

puts "Done — #{imported} imported, #{skipped} skipped"
