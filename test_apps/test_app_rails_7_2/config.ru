# Rails finds the application's root by this file; without it, it takes the next one above.
require File.expand_path('../config/environment', __FILE__)

run Rails.application
