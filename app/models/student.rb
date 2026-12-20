class Student < ApplicationRecord
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true

  has_many :student_study_groups
  has_many :study_groups, through: :student_study_groups
end
