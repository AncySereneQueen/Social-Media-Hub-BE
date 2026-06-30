class FeedPost < ApplicationRecord
  belongs_to :social_profile

  scope :from_followed_sources, -> { joins(:social_profile).where(social_profiles: { followed: true }) }
  scope :latest_first, -> { order(published_at: :desc) }
end
