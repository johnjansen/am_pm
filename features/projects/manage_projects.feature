Feature: Manage projects
  As a product manager
  I want to create and view projects
  So that we can track repositories and descriptions

  Scenario: Create a project
    Given I am on the home page
    When I navigate to the new project page
    And I fill in "Name" with "My App"
    And I fill in "Repo url" with "https://github.com/acme/my_app"
    And I fill in rich text "Description" with "A sample BDD-driven app."
    And I press "Create Project"
    Then I should see "Project was successfully created"
    And I should see "My App"
    And I should see "https://github.com/acme/my_app"
    And I should see "A sample BDD-driven app."

  @javascript
  Scenario: Create a project (JS)
    Given I am on the home page
    And I open a headless browser
    When I navigate to the new project page
    And I fill in "Name" with "My JS App"
    And I fill in "Repo url" with "https://github.com/acme/my_js_app"
    And I fill in rich text "Description" with "Created via a JS-enabled scenario."
    And I press "Create Project"
    Then I should see "Project was successfully created"
    And I should see "My JS App"
    And I should see "https://github.com/acme/my_js_app"
    And I should see "Created via a JS-enabled scenario."
