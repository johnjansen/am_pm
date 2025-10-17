Given('I am on the home page') do
  visit root_path
end

When('I navigate to the new project page') do
  if page.has_link?('New project')
    click_link 'New project'
  else
    visit new_project_path
  end
end

When('I fill in {string} with {string}') do |field, value|
  fill_in field, with: value
end

When('I fill in rich text {string} with {string}') do |field_label, content|
  # Wait for and find the trix editor associated with the description field
  trix_editor = find('trix-editor', wait: 5)
  
  # Use execute_script to set the content via the editor API
  page.execute_script("arguments[0].editor.loadHTML(arguments[1])", trix_editor.native, content)
end

When('I press {string}') do |button|
  click_button button
end

Then('I should see {string}') do |text|
  expect(page).to have_content text
end