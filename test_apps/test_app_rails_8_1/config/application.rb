require File.expand_path('../boot', __FILE__)

require 'rails'
require 'active_record/railtie'

Bundler.require(:default, Rails.env)

module TestAppRails81
  class Application < Rails::Application
    config.load_defaults 8.1
    config.eager_load = false
    config.time_zone = 'Berlin'
    # The test models leave their belongs_to empty, as Rails before 5.0 allowed.
    config.active_record.belongs_to_required_by_default = false
  end
end
