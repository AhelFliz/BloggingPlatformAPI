require_relative '../config/database'
require 'sequel/extensions/migration'

puts "Starting rollback"
Sequel::Migrator.run(DB, 'db/migrations', target: 0)
puts "rollback done"
