module Api
  module V1
    class FeedPostsController < ApplicationController
      def index
        posts = FeedPost
          .from_followed_sources
          .includes(:social_profile)
          .latest_first

        render json: posts.map { |post| serialize_post(post) }
      end

      private

      def serialize_post(post)
        {
          id: post.id,
          platform: post.social_profile.platform,
          authorName: post.social_profile.display_name,
          authorHandle: post.social_profile.handle,
          authorAvatarUrl: post.social_profile.avatar_url,
          profileUrl: post.social_profile.profile_url,
          contentType: post.content_type,
          title: post.title,
          body: post.body,
          mediaUrl: post.media_url,
          sourceUrl: post.source_url,
          publishedAt: post.published_at,
          engagementScore: post.engagement_score
        }
      end
    end
  end
end
