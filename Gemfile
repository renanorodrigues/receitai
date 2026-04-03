source 'https://rubygems.org'

gem 'sinatra', '1.4.7'
gem 'rake'
gem 'sequel'
gem 'sqlite3', '~> 1.4' # sqlite3 > 1.5 may require newer rails/sequel configs sometimes
gem 'telegram-bot-ruby'

# Sinatra 1.4.7 compatibility needs earlier versions of rack and tilt
gem 'rack', '~> 1.6.0'
gem 'tilt', '~> 2.0.0'

# Need to properly parse json
gem 'json'
gem 'webrick'

group :development, :test do
  gem 'dotenv'
  gem 'rspec'
  gem 'rack-test', '~> 0.6.3' # older rack test to be compatible with rack 1.6
end
