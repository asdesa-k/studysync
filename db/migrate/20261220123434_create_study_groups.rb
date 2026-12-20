class CreateStudyGroups < ActiveRecord::Migration[7.0]
  def change
    create_table :study_groups do |t|
      t.string :title, null: false
      t.text :description

      t.timestamps
    end
  end
end
