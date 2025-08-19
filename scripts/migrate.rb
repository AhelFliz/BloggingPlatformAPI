require_relative '../config/database'
require 'sequel/extensions/migration'

puts "Running migrations..."
Sequel::Migrator.run(DB, 'db/migrations')
puts 'Migration completed'
