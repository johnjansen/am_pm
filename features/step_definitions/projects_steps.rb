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
  # Find the label element and get its 'for' attribute to find the associated input
  label = find('label', text: field_label)
  input_id = label[:for]
  
  # Find the trix editor associated with this input and set its content
  editor_selector = "trix-editor[input='#{input_id}']"
  page.execute_script("document.querySelector('#{editor_selector}').editor.loadHTML('#{content}')")
end

When('I press {string}') do |button|
  click_button button
end

Then('I should see {string}') do |text|
  expect(page).to have_content text
end