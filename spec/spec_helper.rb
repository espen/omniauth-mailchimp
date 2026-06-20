require 'bundler/setup'
require 'rspec'
require 'active_support' # initializes IsolatedExecutionState used by Time.current
require 'active_support/time' # provides 100.years.from_now used by the strategy
require 'omniauth'

Dir[File.expand_path('../support/**/*', __FILE__)].each { |f| require f }

RSpec.configure do |config|
  OmniAuth.config.test_mode = true
end
