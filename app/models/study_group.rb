class StudyGroup < ApplicationRecord
  has_many :student_study_groups
  has_many :students, through: :student_study_groups
end
