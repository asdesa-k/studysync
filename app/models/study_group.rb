class StudyGroup < ApplicationRecord
  validates :title, presence: true

  has_many :student_study_groups
  has_many :students, through: :student_study_groups
end
