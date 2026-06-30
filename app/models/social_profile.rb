class SocialProfile < ApplicationRecord
  has_many :feed_posts, dependent: :destroy

  validates :platform, :handle, :display_name, presence: true
end
