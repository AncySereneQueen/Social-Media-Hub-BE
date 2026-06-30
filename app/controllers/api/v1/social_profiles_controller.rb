module Api
  module V1
    class SocialProfilesController < ApplicationController
      def index
        profiles = SocialProfile.order(:platform, :display_name)

        render json: profiles.as_json(only: [
          :id,
          :platform,
          :handle,
          :display_name,
          :avatar_url,
          :profile_url,
          :followed,
          :category
        ])
      end
    end
  end
end
