class CreateStudentStudyGroups < ActiveRecord::Migration[7.0]
  def change
    create_table :student_study_groups do |t|
      t.references :student, null: false, foreign_key: { on_delete: :cascade }
      t.references :study_group, null: false, foreign_key: { on_delete: :cascade }

      t.timestamps
    end
    add_index :student_study_groups, [:student_id, :study_group_id], unique: true
  end
end
