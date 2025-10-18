# am|pm

**agent mode | product manager**

A BDD-driven Rails application that helps write software and develop and manage features using Behavior-Driven Development.

## Stack

- **Rails**: 8.1.0.beta1
- **Ruby**: 3.3.6 (via mise)
- **Frontend**: Tailwind CSS + Importmap
- **Rich Text**: Action Text with Trix editor
- **Testing**: cucumber-rails with Capybara and Selenium
- **Database**: 
  - Development/Test: SQLite3
  - Production: MySQL2

## Local Setup

1. Install Ruby and dependencies:
   ```bash
   mise install
   ```

2. Configure bundler to skip production gems:
   ```bash
   bundle config set --local without 'production'
   ```

3. Install gems and setup database:
   ```bash
   bin/bundle install
   bin/rails db:prepare
   ```

4. Start the development server:
   ```bash
   bin/rails server
   ```

5. Run BDD tests:
   ```bash
   bin/cucumber
   ```

## Production Database

Set the `DATABASE_URL` environment variable:

```
mysql2://user:password@host:3306/database_name?encoding=utf8mb4&ssl-mode=REQUIRED
```

## BDD Workflow

1. Write a failing feature first
2. Run `bin/cucumber` to see it fail (RED)
3. Implement code to make it pass (GREEN)
4. Refactor if needed

This ensures all features are driven by business requirements and thoroughly tested.

## JS/Browser testing

- JS scenarios are tagged with `@javascript` and run in headless Chrome via Selenium (configured in `features/support/env.rb`).
- Run only JS scenarios:
  ```bash
  bin/cucumber --tags @javascript
  ```
- Tip: keep ChromeDriver compatible with your Chrome version to avoid flakiness.
