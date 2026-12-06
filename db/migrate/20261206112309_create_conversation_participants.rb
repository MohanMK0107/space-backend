class CreateConversationParticipants < ActiveRecord::Migration[8.1]
  def change
    create_table :conversation_participants do |t|
      t.bigint :conversation_id, null: false
      t.bigint :user_id, null: false
      t.datetime :joined_at, null: false
      t.datetime :left_at
      t.timestamps
    end
  end
end
