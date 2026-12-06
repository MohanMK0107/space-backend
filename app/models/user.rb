class User < ApplicationRecord
  has_many :posts, class_name: 'Post', dependent: :destroy
  has_many :conversations, class_name: 'Conversation', foreign_key: 'user_id', dependent: :destroy
  belongs_to :group, class_name: 'Group', foreign_key: 'owner_id', optional: true
end
