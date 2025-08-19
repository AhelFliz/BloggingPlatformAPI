require 'sequel'
require 'pg'

DB = Sequel.connect(
	adapter: :postgres,
	user: ENV['DB_USER'],
	password: ENV['DB_PASSWORD'],
	host: 'localhost',
  database: 'blog_api_dev'
)
