Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  namespace :api do
    namespace :v1 do
      resources :social_profiles, only: [:index]
      resources :feed_posts, only: [:index]
    end
  end
end
