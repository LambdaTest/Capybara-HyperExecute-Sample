source 'http://rubygems.org'

gem 'mime-types', '~> 2.0'
gem 'rake'
# 10.2.0 fails with "undefined method 'map' for nil".
gem 'cucumber', '9.2.0'
gem 'capybara'
gem 'selenium-webdriver', '4.9.0'
gem 'rspec'
gem 'parallel_tests'
gem "ffi"

# Windows only.
if Gem.win_platform?
  # Newer native releases segfault on this Ruby; keep the versions bundled with 3.1.2.
  gem 'win32ole', '1.8.8'
  gem 'bigdecimal', '3.1.1'
end
