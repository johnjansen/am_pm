# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

## Quick commands needed for development

**Environment/setup:**
- Install deps: `bundle install` — .ruby-version is authoritative (ruby-3.5.0). README's 3.3.6 note is outdated; no mise manifests present.
- Prepare DB: `bin/rails db:prepare`

**Development server:**
- `bin/dev` (foreman via Procfile.dev) or `bin/rails server` (port 3000)

**Linting:**
- Ruby style: `bin/rubocop`

**Security scans:**
- Gem audit: `bin/bundler-audit`
- JS importmap audit: `bin/importmap audit`
- Brakeman: `bin/brakeman --no-pager`

**Testing (Minitest):**
- All tests: `bin/rails test`
- System tests: `bin/rails test:system`
- Single test (path:line): `bin/rails test test/controllers/projects_controller_test.rb:10`

**Testing (Cucumber BDD):**
- All features: `bin/cucumber`
- By tag (from README): `bin/cucumber --tags @javascript`
- Headed/headless control: tag scenarios with `@headed` or `@headless`, or set `CAPYBARA_DRIVER=selenium_chrome`/`selenium_chrome_headless`.
- In-feature step: `And I open a headed browser` or `And I open a headless browser`.
- Single scenario (path:line): `bin/cucumber features/projects/manage_projects.feature:12`

**Database seeding for test (matches CI):**
- `env RAILS_ENV=test bin/rails db:seed:replant`

**Build/assets:**
- Precompile: `bin/rails assets:precompile`

**Docker build/run:**
- `docker build -t am_pm .`
- `docker run -d -p 80:80 -e RAILS_MASTER_KEY=$(cat config/master.key) --name am_pm am_pm`

**Full CI-like run locally:**
- `bin/ci`

## High-level architecture overview (big picture)

**Framework and versions:**
- Rails 8.1 defaults; Ruby 3.5.0 from .ruby-version (Dockerfile uses 3.5.0.preview1). Prefer .ruby-version over the outdated Ruby note in README.

**App domain and resources:**
- Projects resource (app/models/project.rb, projects_controller, views) with attributes name, repo_url, and rich text description via Action Text (has_rich_text :description). Root route is projects#index.

**Data and storage:**
- Dev/test: SQLite3; Production: MySQL2 (per Gemfile/README). Active Storage and Action Text tables included.

**Frontend:**
- Importmap-managed JS; Hotwire (Turbo + Stimulus); Tailwind CSS via tailwindcss-rails; Trix editor for Action Text.

**Background/infra hooks:**
- Solid Cache/Queue/Cable gems present; Puma plugin for Solid Queue is optional via env var. Thruster and Kamal are included for containerized serving/deployment.

**Testing strategy:**
- Cucumber BDD with cucumber-rails, Capybara, headless Chrome via Selenium (configured in features/support/env.rb). Feature files under features/, step definitions under features/step_definitions/.
- Minitest under test/ with fixtures and system tests. CI runs unit/integration and system tests in separate jobs.

**Processes and local dev orchestration:**
- bin/dev uses foreman to run Procfile.dev (web server, Tailwind watcher). Puma configured in config/puma.rb.

**CI pipeline shape:**
- .github/workflows/ci.yml plus bin/ci orchestrate: bundler-audit, importmap audit, RuboCop, Brakeman, Rails tests, and system tests (screenshots uploaded on failure).

## Important bits from README

**BDD workflow:** Start with Cucumber (RED-GREEN-REFACTOR). Run bin/cucumber first; if it fails due to test failures, stop and fix before proceeding.

**JS/browser tests:** Scenarios tagged @javascript run in headless Chrome via Selenium. Example: `bin/cucumber --tags @javascript`

**Production DB URL example:**
```
mysql2://user:password@host:3306/database_name?encoding=utf8mb4&ssl-mode=REQUIRED
```

No CLAUDE, Cursor, or Copilot rules files were found in this repo.