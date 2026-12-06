class Group < ApplicationRecord
  belongs_to :user, class_name: 'User', foreign_key: 'user_id'
  belongs_to :conversation, class_name: 'Conversation', foreign_key: 'conversation_id'
end
