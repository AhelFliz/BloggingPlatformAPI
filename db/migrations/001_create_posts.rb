Sequel.migration do
  up do
  	create_table :posts do
  		primary_key :id
			String :title, null: false
			Text :content, null: false
			String :category
			column :tags, :json
			DateTime :created_at
			DateTime :updated_at
		end
	end

	down do
		drop_table :posts
	end
end
