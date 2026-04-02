require 'sequel'

namespace :db do
  desc "Run migrations"
  task :migrate, [:version] do |t, args|
    require 'sequel/core'
    require 'logger'
    Sequel.extension :migration

    db_path = File.expand_path('../db/receitai.db', __FILE__)
    db = Sequel.connect("sqlite://#{db_path}")
    db.loggers << Logger.new($stdout)

    migrations_dir = File.expand_path('../db/migrate', __FILE__)

    if args[:version]
      puts "Migrating to version #{args[:version]}"
      Sequel::Migrator.run(db, migrations_dir, target: args[:version].to_i)
    else
      puts "Migrating to latest"
      Sequel::Migrator.run(db, migrations_dir)
    end
  end

  desc "Run migrations for test"
  task :migrate_test do
    require 'sequel/core'
    Sequel.extension :migration

    db_path = File.expand_path('../db/receitai_test.db', __FILE__)
    db = Sequel.connect("sqlite://#{db_path}")
    migrations_dir = File.expand_path('../db/migrate', __FILE__)
    
    Sequel::Migrator.run(db, migrations_dir)
  end
end
