class Student < ApplicationRecord
  has_many :student_study_groups
  has_many :study_groups, through: :student_study_groups
end
