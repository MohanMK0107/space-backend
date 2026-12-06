class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.bigint :user_id, null: false
      t.text :caption
      t.timestamps
    end
  end
end
