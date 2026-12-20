require "application_system_test_case"

class StudyGroupsTest < ApplicationSystemTestCase
  setup do
    @study_group = study_groups(:one)
  end

  test "visiting the index" do
    visit study_groups_url
    assert_selector "h1", text: "Study groups"
  end

  test "should create study group" do
    visit study_groups_url
    click_on "New study group"

    fill_in "Description", with: @study_group.description
    fill_in "Title", with: @study_group.title
    click_on "Create Study group"

    assert_text "Study group was successfully created"
    click_on "Back"
  end

  test "should update Study group" do
    visit study_group_url(@study_group)
    click_on "Edit this study group", match: :first

    fill_in "Description", with: @study_group.description
    fill_in "Title", with: @study_group.title
    click_on "Update Study group"

    assert_text "Study group was successfully updated"
    click_on "Back"
  end

  test "should destroy Study group" do
    visit study_group_url(@study_group)
    click_on "Destroy this study group", match: :first

    assert_text "Study group was successfully destroyed"
  end
end
