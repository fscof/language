require 'sinatra'
require 'sinatra/activerecord'
require 'json'

require_relative 'models/word'

set :database, { adapter: 'sqlite3', database: ENV.fetch('DATABASE_PATH', 'db/vocabulary.db') }

before do
  content_type :json
end

helpers do
  def json_body
    JSON.parse(request.body.read)
  rescue JSON::ParserError
    halt 400, { error: 'Invalid JSON' }.to_json
  end
end

# List all words, optional ?search= filter
get '/words' do
  words = Word.all
  words = words.where('spanish LIKE ? OR english LIKE ?', "%#{params[:search]}%", "%#{params[:search]}%") if params[:search]
  words = words.where(frequency: params[:frequency]) if params[:frequency]
  words.order(:spanish).to_json
end

# Get a single word by id
get '/words/:id' do
  word = Word.find_by(id: params[:id])
  halt 404, { error: 'Not found' }.to_json unless word
  word.to_json
end

# Add one word or a batch of words
# Single: { "spanish": "hola", "english": "hello", "source_page": "12" }
# Batch:  { "words": [{ "spanish": "hola", ... }, ...] }
post '/words' do
  body = json_body

  entries = body.key?('words') ? body['words'] : [body]

  created = []
  errors  = []

  entries.each do |attrs|
    word = Word.new(
      spanish:    attrs['spanish'],
      english:    attrs['english'],
      notes:      attrs['notes'],
      date_added: attrs['date_added'],
      frequency:  attrs['frequency'],
      source_page: attrs['source_page']
    )
    if word.save
      created << word
    else
      errors << { word: attrs['spanish'], errors: word.errors.full_messages }
    end
  end

  status created.any? ? 201 : 422
  { created: created, errors: errors }.to_json
end

# Delete a word by id
delete '/words/:id' do
  word = Word.find_by(id: params[:id])
  halt 404, { error: 'Not found' }.to_json unless word
  word.destroy
  { deleted: word }.to_json
end
