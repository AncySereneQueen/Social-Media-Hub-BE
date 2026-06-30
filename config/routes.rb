Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :social_profiles, only: [:index]
      resources :feed_posts, only: [:index]
    end
  end
end
