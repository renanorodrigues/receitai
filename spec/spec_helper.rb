ENV['RACK_ENV'] = 'test'
require_relative '../config/database'
require 'rspec'
require 'rack/test'

RSpec.configure do |config|
  # Wrap every test in a transaction database, so records are not persisted
  config.around(:each) do |example|
    DB.transaction(rollback: :always, auto_savepoint: true) { example.run }
  end
end
