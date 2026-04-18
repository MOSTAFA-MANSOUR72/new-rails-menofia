class Post < ApplicationRecord
  # One-to-Many: Post belongs to a creator (User)
  belongs_to :user, foreign_key: :user_id
  alias_attribute :creator, :user

  # Many-to-Many: Post can have many editors
  has_many :editor_posts
  has_many :editors, through: :editor_posts, source: :editor
end
