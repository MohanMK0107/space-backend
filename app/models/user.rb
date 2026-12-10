class User < ApplicationRecord
  has_many :posts, class_name: 'Post', dependent: :destroy
  has_one :email_verification, class_name: 'EmailVerification', dependent: :destroy
  has_many :conversation_participants, class_name: 'ConversationParticipant', foreign_key: 'user_id', dependent: :destroy

  has_many :conversations, class_name: 'Conversation', through: :conversation_participants, dependent: :destroy
  belongs_to :group, class_name: 'Group', foreign_key: 'owner_id', optional: true
  has_secure_password
end
