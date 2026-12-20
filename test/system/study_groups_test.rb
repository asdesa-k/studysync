require "application_system_test_case"

class StudyGroupsTest < ApplicationSystemTestCase
  test "create, view and delete a study group" do
    visit study_groups_path

    click_on "New group"

    fill_in "Title", with: "Test Demo Group"
    fill_in "Description", with: "For system test"
    click_on "Create Study group"

    assert_text "Group saved successfully!"
    assert_text "Test Demo Group"

    click_on "Show", match: :first
    assert_text "Test Demo Group"

    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Group deleted."
    assert_no_text "Test Demo Group"
  end
end
