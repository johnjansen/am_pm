Given(/^I open a (headed|headless) browser$/i) do |mode|
  case mode.downcase
  when 'headed', 'head'
    Capybara.current_driver = :selenium_chrome
  when 'headless'
    Capybara.current_driver = :selenium_chrome_headless
  else
    raise "Unsupported browser mode: #{mode}"
  end
end

After('@headed,@headless') do
  Capybara.use_default_driver
end
