class CreateEditorsPostsJoinTable < ActiveRecord::Migration[8.1]
  def change
    create_table :editors_posts, id: false do |t|
      t.references :post , null: false, foreign_key: true
      t.references :editor, null: false, foreign_key: { to_table: :users }
    end

    add_index :editors_posts, [:post_id, :editor_id], unique: true
  end
end
