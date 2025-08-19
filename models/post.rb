class Post < Sequel::Model
  plugin :timestamps, update_on_create: true

  def validate
  	super
		errors.add(:title, 'cannot be empty') if !title || title.empty?
	  errors.add(:content, 'cannot be empty') if !content || content.empty?
	  errors.add(:title, 'is too short') if title && title.length < 1
  end

  def tags=(value)
  	if value.class == Array
  		super(value.to_json)
  	else
  		super(value)
  	end
  end

  def tags
  	value = super
  	value ? JSON.parse(value) : []
  end
end
