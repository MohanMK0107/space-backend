class Post < ApplicationRecord
  belongs_to :user, class_name: 'User', foreign_key: 'user_id'
  has_many :post_attachments, class_name: 'PostAttachment', foreign_key: 'post_id', dependent: :destroy
end
