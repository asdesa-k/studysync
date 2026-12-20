# StudySync
Domain and problem:
StudySync is a web application for university students to find study partners and organize study groups. It helps students meet classmates and plan study sessions.

Target user:
University students.

Core user stories:
1. As a student, I want to create a study group, so that other students can join.
2. As a student, I want to view available study sessions, so that I can join a group.
3. As a student, I want to send messages inside a group, so that I can talk with group members.

Main entities and their relationship:
- Student (application user)
- StudyGroup
A student can join many study groups. A study group can have many students (many-to-many).

Frontend approach:
Rails + Turbo
## Features implemented
- Full CRUD operations for students and study groups
- Filter records by name / title
- Sorting
- Pagination
- Eager loading to avoid N+1 query problem

## How to run the project
```
bundle install
rails db:migrate
rails s
```
## Routes
- GET /students
- GET /study_groups
# Student & Study Group Rails Turbo Application
Course project for Tasks 5–7.
This app implements students and study groups with many‑to‑many relationship.

## Features
- Full CRUD operations for Students and Study Groups
- Many‑to‑many association: students can join multiple groups
- List pages: filtering, sorting and server‑side pagination
- Turbo Stream for partial updates (no full page reloads)
- Server‑side validation
- Flash notifications after create / update / delete
- Confirm dialog before deletion
- Empty state messages when no records exist

## How to run
```bash
bundle install
rails db:create
rails db:migrate
rails server
