class CreateGroupMembers < ActiveRecord::Migration[8.1]
  def change
    create_table :group_members do |t|
      t.bigint :group_id, null: false
      t.bigint :user_id, null: false
      t.string :role, null: false
      t.datetime :joined_at, null: false
      t.timestamps
    end
  end
end
