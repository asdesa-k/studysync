class StudentStudyGroup < ApplicationRecord
  belongs_to :student
  belongs_to :study_group
end
