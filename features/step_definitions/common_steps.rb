Given /^I am on the to-do app$/ do
  visit "https://www.testmuai.com/selenium-playground/todo-app/"
  # The page is server-rendered: clicks made before React hydrates it are discarded.
  Selenium::WebDriver::Wait.new(timeout: 30).until do
    page.evaluate_script("['input[name=li1]', 'input[name=li2]', '#sampletodotext', '#addbutton'].every(s => Object.keys(document.querySelector(s) || {}).some(k => k.startsWith('__reactProps')))")
  end
end
