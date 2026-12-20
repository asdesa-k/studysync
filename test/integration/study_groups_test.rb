require "test_helper"

class StudyGroupsTest < ActionDispatch::IntegrationTest
  test "loads study group index" do
    get study_groups_url
    assert_response :success
  end

  test "create study group" do
    post study_groups_url, params: { study_group: { title: "Math" } }
    assert_redirected_to study_groups_url
  end

  test "filter study groups by title" do
    get study_groups_url, params: { filter: "Math" }
    assert_response :success
  end

  test "sort study groups by title" do
    get study_groups_url, params: { sort: "title", dir: "asc" }
    assert_response :success
  end
end
