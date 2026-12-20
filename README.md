# Student & Study Group Rails Turbo Application
Course Tasks 5,6,7,8.
This is a Ruby on Rails 7 application using Hotwire‑Turbo.
The system manages students and study‑groups with many‑to‑many relationship.

## Entity Relationship (ER‑Diagram)
- Student
  - attributes: name, email
  - many‑to‑many with StudyGroup via join table `student_study_groups`
- StudyGroup
  - attributes: title, description
  - many‑to‑many with Student via join table `student_study_groups`
- Join table: student_study_groups holds student_id and study_group_id.

## Features
- Full CRUD operations for Students and Study Groups
- Many‑to‑many association: students join multiple study groups
- List pages: server‑side filtering, sorting and pagination
- Turbo‑Stream partial updates (no full‑page reloads)
- Server‑side model validations
- Flash success notifications
- Delete confirmation dialog
- Empty‑state UI for empty lists
- Seed example test data

## How to run (fresh clone)
```bash
bundle install
rails db:create
rails db:migrate
rails db:seed
rails server
```
Open browser: `http://localhost:3000`

## Run tests
```bash
rails test:system
```
## Routes
- Students index: `/students`
- Study Groups index: `/study_groups`
