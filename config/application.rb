require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "action_controller/railtie"

Bundler.require(*Rails.groups)

module SocialMediaHub
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true

    config.middleware.insert_before 0, Rack::Cors do
      allow do
        origins "http://localhost:4200"
        resource "*", headers: :any, methods: [:get, :post, :patch, :put, :delete, :options]
      end
    end
  end
end
