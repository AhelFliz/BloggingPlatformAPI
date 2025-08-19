require 'sinatra'
require 'sinatra/json'
require 'dotenv/load'
require 'json'

require_relative 'config/database'
require_relative 'models/post'

# require_relative 'routes/posts' -> Next implementation

get '/' do
  'Hello API'
end

get '/posts' do
	content_type :json

	posts = if params[:term] && !params[:term].empty?
		search_term = "%#{params[:term]}%"
		Post.where(Sequel.ilike(:title, search_term))
	else	
		Post.all
	end

	json(posts.map(&:values))
end

get '/posts/:id' do
	content_type :json

	begin
		single_post = Post[params[:id]]
		if single_post
			json(single_post.values)
		else
			status 404
			json(error: 'Post not found')
		end
		
	rescue => e
		status 404
		json(error: "Post was not found, error: #{e.message}")
	end
end

post '/posts' do
  content_type :json
  
  begin
    raw_body = request.body.read
    data = JSON.parse(raw_body)
    
    new_post = Post.new(
      title: data['title'],
      content: data['content'], 
      category: data['category'],
      tags: data['tags']
    )

    if new_post.valid?
      new_post.save
      status 201
      json(new_post.values)
    else
      status 400
      json(errors: new_post.errors)
    end

  rescue JSON::ParserError => e
    puts "JSON Parse Error: #{e.message}"
    status 400
    json(error: 'Invalid JSON format')
  rescue => e
    puts "General Error: #{e.message}"
    puts "Error class: #{e.class}"
    puts "Backtrace: #{e.backtrace.first(5)}"
    status 500
    json(error: e.message)
  end
end

put '/posts/:id' do
	content_type :json

	begin
		raw_body = request.body.read
	  data = JSON.parse(raw_body)
	 	
	 	post = Post[params[:id]]
	 	if post
	 		post.set(
        title: data['title'],
        content: data['content'], 
        category: data['category'],
        tags: data['tags']
      )
		 	if post.valid?
        post.save
        status 200
        json(post.values)
      else
        status 400
        json(errors: post.errors)
      end
    else
      status 404
      json(error: 'Post not found')
    end

	rescue JSON::ParserError => e
		status 400
    json(error: 'Invalid JSON format')
  rescue => e
  	status 500
  	json(error: e.message)
	end
end

delete '/posts/:id' do
	content_type :json

	begin
		post_to_delete = Post[params[:id]]
		if post_to_delete
			post_to_delete.delete
			status 204
		else
			status 404
			json(error: "Post not found")
		end
	rescue StandardError => e
		status 500
		json(error: e.message)
	end
end

get '/health' do
	begin
		DB.test_connection
		status 200
    json(
      status: 'healthy',
      database: 'connected',
      timestamp: Time.now.utc.iso8601
    )
	rescue StandardError => e
		status 500
		json(
      status: 'unhealthy',
      database: 'error',
      error: e.message
    )
	end
end

