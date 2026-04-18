class User < ApplicationRecord
  has_many :created_posts, foreign_key: :user_id, class_name: "Post"
  has_many :posts, foreign_key: :user_id

  has_many :editor_posts, foreign_key: :editor_id
  has_many :edited_posts, through: :editor_posts, source: :post
end
