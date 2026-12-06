class CreatePostAttachments < ActiveRecord::Migration[8.1]
  def change
    create_table :post_attachments do |t|
      t.bigint :post_id, null: false
      t.string :file_key, null: false
      t.string :file_name, null: false
      t.string :content_type, null: false
      t.bigint :file_size, null: false
      t.integer :media_type, null: false
      t.timestamps
    end
  end
end
