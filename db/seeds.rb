profiles = [
  {
    platform: "Instagram",
    handle: "@maya.frames",
    display_name: "Maya Frames",
    category: "friend",
    avatar_url: "https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=160&q=80",
    profile_url: "https://instagram.com/maya.frames"
  },
  {
    platform: "YouTube",
    handle: "@buildbetter",
    display_name: "Build Better",
    category: "channel",
    avatar_url: "https://images.unsplash.com/photo-1527980965255-d3b416303d12?auto=format&fit=crop&w=160&q=80",
    profile_url: "https://youtube.com/@buildbetter"
  },
  {
    platform: "X",
    handle: "@nina_notes",
    display_name: "Nina Notes",
    category: "friend",
    avatar_url: "https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=160&q=80",
    profile_url: "https://x.com/nina_notes"
  },
  {
    platform: "LinkedIn",
    handle: "design-daily",
    display_name: "Design Daily",
    category: "page",
    avatar_url: "https://images.unsplash.com/photo-1556157382-97eda2d62296?auto=format&fit=crop&w=160&q=80",
    profile_url: "https://linkedin.com/company/design-daily"
  },
  {
    platform: "Reddit",
    handle: "r/rails",
    display_name: "Rails Community",
    category: "channel",
    avatar_url: "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=160&q=80",
    profile_url: "https://reddit.com/r/rails"
  },
  {
    platform: "Instagram",
    handle: "@not_followed_brand",
    display_name: "Not Followed Brand",
    category: "page",
    followed: false,
    avatar_url: "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=160&q=80",
    profile_url: "https://instagram.com/not_followed_brand"
  }
]

profiles.each do |attributes|
  profile = SocialProfile.create!(attributes.reverse_merge(followed: true))

  next unless profile.followed?

  FeedPost.create!(
    social_profile: profile,
    content_type: profile.category == "channel" ? "video" : "post",
    title: "#{profile.display_name} shared something new",
    body: "A fresh update from #{profile.handle}, included because this source is followed.",
    media_url: "https://images.unsplash.com/photo-1495020689067-958852a7765e?auto=format&fit=crop&w=1000&q=80",
    source_url: profile.profile_url,
    published_at: rand(1..48).hours.ago,
    engagement_score: rand(20..980)
  )
end
