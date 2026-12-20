# Table descriptions
## students
Purpose: Store student users
Columns:
- id: primary key
- name: string, not null
- email: string, unique, not null
- created_at, updated_at: timestamps

## study_groups
Purpose: Store study group information
Columns:
- id: primary key
- title: string, not null
- description: text
- created_at, updated_at: timestamps

## student_study_groups
Purpose: Join table for many-to-many relationship
Columns:
- id: primary key
- student_id: bigint, foreign key, on_delete: cascade
- study_group_id: bigint, foreign key, on_delete: cascade
- created_at, updated_at: timestamps

Indexes:
- student_study_groups: composite unique index on [student_id, study_group_id]
