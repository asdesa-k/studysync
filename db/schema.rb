# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2026_12_20_123439) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "student_study_groups", force: :cascade do |t|
    t.bigint "student_id", null: false
    t.bigint "study_group_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["student_id", "study_group_id"], name: "index_student_study_groups_on_student_id_and_study_group_id", unique: true
    t.index ["student_id"], name: "index_student_study_groups_on_student_id"
    t.index ["study_group_id"], name: "index_student_study_groups_on_study_group_id"
  end

  create_table "students", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_students_on_email", unique: true
  end

  create_table "study_groups", force: :cascade do |t|
    t.string "title", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "student_study_groups", "students", on_delete: :cascade
  add_foreign_key "student_study_groups", "study_groups", on_delete: :cascade
end
