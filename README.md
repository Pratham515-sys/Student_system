# Campus Desk

A responsive student directory and notes app built with Ruby on Rails. Campus Desk demonstrates practical CRUD workflows, search and filtering, CSV reporting, validation, and automated checks.

## Features

- Student dashboard with total, active, and course counts
- Search by student name, roll number, course, or email; filter by enrollment status
- Paginated directory and detailed student profiles
- Student create, view, edit, and delete flows with normalized identifiers and validation
- CSV export with formula-injection protection for spreadsheet applications
- Notes create, view, edit, and delete flows
- Responsive layout, accessible labels, validation messages, and delete confirmations
- GitHub Actions workflow for tests, linting, and security scans

## Tech stack

Ruby 3.4 · Rails 8 · SQLite · Hotwire · Import Maps · Minitest · RuboCop · Brakeman · GitHub Actions

## Run locally

Requirements: Ruby 3.4.8, Bundler, and SQLite 3.

```sh
bundle install
bin/rails db:prepare
bin/rails db:seed
bin/rails server
```

Visit <http://localhost:3000>. The seed command adds fictional sample students and notes; it is safe to rerun.

## Tests and quality checks

```sh
bin/rails test
bin/rubocop
bin/brakeman --no-pager
bin/importmap audit
```

The GitHub Actions workflow runs checks for pushes to `main` and `master` and for pull requests.

## JSON and CSV

Student records support JSON responses through Rails resource routes, for example:

```sh
curl -H "Accept: application/json" http://localhost:3000/students.json
curl -L http://localhost:3000/students-export -o students.csv
```

## Portfolio summary

> Built Campus Desk, a Ruby on Rails student-management app with a searchable, filterable, and paginated directory; validated student profiles; safe CSV exports; a notes workspace; responsive views; and automated CI checks.

## Publish to GitHub

Create an empty repository, then from this project directory:

```sh
git add .
git commit -m "Build Campus Desk student management app"
git branch -M main
git remote add origin <repository-url>
git push -u origin main
```

Add screenshots of the dashboard and student profile here before sharing the repository. Keep `config/master.key`, local SQLite databases, and real personal information out of Git; the ignore rules exclude the key and databases.

## Scope

This is a portfolio/demo app, not a production student information system. It has no user accounts or authorization; use fictional data only until access control and deployment security are added.
