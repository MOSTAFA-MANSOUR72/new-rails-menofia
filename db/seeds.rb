# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing data
EditorPost.delete_all
Post.delete_all
User.delete_all

# Create Users (Authors/Creators)
puts "Creating users..."
user1 = User.create!(
  name: "Alice Johnson",
  email: "alice@example.com"
)

user2 = User.create!(
  name: "Bob Smith",
  email: "bob@example.com"
)

user3 = User.create!(
  name: "Charlie Brown",
  email: "charlie@example.com"
)

user4 = User.create!(
  name: "Diana Prince",
  email: "diana@example.com"
)

puts "✓ Created #{User.count} users"

# Create Posts (with creators/authors)
puts "Creating posts..."
post1 = Post.create!(
  title: "Introduction to Ruby",
  content: "Ruby is a dynamic, open source programming language with a focus on simplicity and productivity.",
  user: user1
)

post2 = Post.create!(
  title: "Rails Best Practices",
  content: "In this post, I'll share some best practices for building Rails applications.",
  user: user1
)

post3 = Post.create!(
  title: "Understanding Active Record Associations",
  content: "Active Record makes working with associations easy. This guide covers the different types of associations.",
  user: user2
)

post4 = Post.create!(
  title: "Testing in Rails",
  content: "Testing is an important part of any Rails application. Learn best practices for writing tests.",
  user: user2
)

post5 = Post.create!(
  title: "Getting Started with PostgreSQL",
  content: "PostgreSQL is a powerful, open source relational database. Let's explore how to use it with Rails.",
  user: user3
)

puts "✓ Created #{Post.count} posts"

# Create Many-to-Many relationships (Editors)
# post1 (Alice's post) is edited by Bob and Charlie
puts "Creating editor relationships..."

EditorPost.create!(post: post1, editor: user2)  # Bob edits Alice's post
EditorPost.create!(post: post1, editor: user3)  # Charlie edits Alice's post

EditorPost.create!(post: post2, editor: user3)  # Charlie edits Alice's post
EditorPost.create!(post: post2, editor: user4)  # Diana edits Alice's post

# post3 (Bob's post) is edited by Alice and Diana
EditorPost.create!(post: post3, editor: user1)  # Alice edits Bob's post
EditorPost.create!(post: post3, editor: user4)  # Diana edits Bob's post

# post4 (Bob's post) is edited by Charlie
EditorPost.create!(post: post4, editor: user3)  # Charlie edits Bob's post

# post5 (Charlie's post) is edited by Alice and Bob
EditorPost.create!(post: post5, editor: user1)  # Alice edits Charlie's post
EditorPost.create!(post: post5, editor: user2)  # Bob edits Charlie's post

puts "✓ Created #{EditorPost.count} editor relationships"

# Display summary
puts "\n📊 Seed Data Summary:"
puts "  Users: #{User.count}"
puts "  Posts: #{Post.count}"
puts "  Editor Relationships: #{EditorPost.count}"
puts "\n✅ Seed data loaded successfully!"
