require 'sequel'
require 'sqlite3'
require 'fileutils'

# Ensure db directory exists
db_dir = File.expand_path('../../db', __FILE__)
FileUtils.mkdir_p(db_dir)

env = ENV['RACK_ENV'] || 'development'
db_file = env == 'test' ? 'receitai_test.db' : 'receitai.db'

DB = Sequel.connect("sqlite://#{db_dir}/#{db_file}")

# Load models
require_relative '../models/receita'
