require "test_helper"

class StudentsTest < ActionDispatch::IntegrationTest
  test "loads student index" do
    get students_url
    assert_response :success
  end

  test "create student" do
    post students_url, params: { student: { name: "Alice", email: "alice@test.com" } }
    assert_redirected_to students_url
  end

  test "filter students by name" do
    get students_url, params: { filter: "Alice" }
    assert_response :success
  end

  test "sort students by name" do
    get students_url, params: { sort: "name", dir: "asc" }
    assert_response :success
  end
end
