require 'yaml'
require 'selenium/webdriver'
require 'capybara/cucumber'

TASK_ID = (ENV['TASK_ID'] || 0).to_i
CONFIG_NAME = ENV['CONFIG_NAME'] || 'single'

CONFIG = YAML.load(File.read(File.join(File.dirname(__FILE__), "../../config/#{CONFIG_NAME}.config.yml")))
CONFIG['user'] = ENV['LT_USERNAME'] || CONFIG['user']
CONFIG['key'] = ENV['LT_ACCESS_KEY'] || CONFIG['key']


Capybara.register_driver :lambdatest do |app|


  options = Selenium::WebDriver::Chrome::Options.new
  options.browser_version = "latest"
  options.add_option("LT:Options", {
    "build" => "hyperexecute-capybara-lambdatest",
    "name" => "capybara-lambdatest",
    "video" => true,
    "network" => true,
    "console" => true,
    "visual" => true
  })

  driver = Capybara::Selenium::Driver.new(app,
    browser: :remote,
    url: "https://#{CONFIG['user']}:#{CONFIG['key']}@#{CONFIG['server']}/wd/hub",
    capabilities: options
  )

  # Capybara's Chrome reset clears storage for origin "*", which current Chrome rejects and which
  # failed every scenario in teardown. A singleton method overrides the Chrome specialization.
  def driver.reset!
    @browser&.navigate&.to('about:blank')
  end

  driver
end

Capybara.default_driver = :lambdatest
Capybara.run_server = false
