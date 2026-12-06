class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      t.bigint :conversation_id, null: false
      t.bigint :sender_id, null: false
      t.text :content, null: false
      t.integer :message_type, null: false
      t.timestamps
    end
  end
end
