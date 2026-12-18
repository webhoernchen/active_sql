ENV["RAILS_ENV"] ||= "test"
require File.expand_path('../../config/environment', __FILE__)
require 'rails/test_help'
require 'shoulda-context'
require 'mocha/minitest'
# The shared tests and factories use factory_girl's name.
FactoryGirl = FactoryBot unless defined?(FactoryGirl)
require File.expand_path(File.dirname(__FILE__) + "/../../../test/test_helper")
Dir[File.expand_path(File.dirname(__FILE__) + "/../../../test/**/*_test.rb")].sort.each do |model|
  require model
end
