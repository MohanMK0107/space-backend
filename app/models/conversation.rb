class Conversation < ApplicationRecord
  has_many :messages, class_name: 'Message', foreign_key: 'conversation_id', dependent: :destroy
  has_many :conversation_participants, class_name: 'ConversationParticipant', foreign_key: 'conversation_id', dependent: :destroy
  has_many :users, through: :conversation_participants
end
