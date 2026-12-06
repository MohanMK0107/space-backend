class CreateGroups < ActiveRecord::Migration[8.1]
  def change
    create_table :groups do |t|
      t.string :name, null: false
      t.text :bio
      t.string :avatar_key
      t.bigint :conversation_id, null: false
      t.bigint :owner_id, null: false
      t.timestamps
    end
  end
end
