require "test_helper"

class StudentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @student = Student.create!(roll_no: "STU-001", name: "Alex Morgan", age: 20, course: "Computer Science", email: "alex@example.com", status: "active")
  end

  test "should get index" do
    get students_url
    assert_response :success
  end

  test "search filters students by name" do
    get students_url, params: { q: "Alex" }
    assert_response :success
    assert_select "td", text: "Alex Morgan"
    assert_select "td", text: "Jamie Lee", count: 0
  end

  test "filters students by status" do
    get students_url, params: { status: "active" }
    assert_response :success
    assert_select "td", text: "Alex Morgan"
    assert_select "td", text: "Jamie Lee", count: 0
  end

  test "exports student directory as CSV" do
    get export_students_url
    assert_response :success
    assert_equal "text/csv", response.media_type
    assert_includes response.body, "roll_no,name,age,course,email,phone,status"
    assert_includes response.body, "STU-001"
  end

  test "CSV export neutralizes spreadsheet formulas in user data" do
    Student.create!(roll_no: "STU-003", name: "=SUM(1,1)", course: "Math", status: "active")
    get export_students_url
    assert_response :success
    assert_includes response.body, "'=SUM(1,1)"
  end

  test "pagination preserves the search and shows the next page" do
    20.times do |index|
      Student.create!(roll_no: "PAGE-#{index}", name: "Page Student #{index}", course: "Math", status: "active")
    end
    get students_url, params: { q: "Page Student", page: 2 }
    assert_response :success
    assert_select ".pagination", text: /Page 2 of 2/
    assert_select ".pagination a[href*='q=Page\+Student']"
  end

  test "should get new" do
    get new_student_url
    assert_response :success
  end

  test "should create student" do
    assert_difference("Student.count") do
      post students_url, params: { student: { age: @student.age, course: @student.course, name: "Taylor Reed", roll_no: "STU-003", status: "active" } }
    end

    assert_redirected_to student_url(Student.last)
  end

  test "should show student" do
    get student_url(@student)
    assert_response :success
  end

  test "should get edit" do
    get edit_student_url(@student)
    assert_response :success
  end

  test "should update student" do
    patch student_url(@student), params: { student: { age: @student.age, course: @student.course, name: @student.name, roll_no: @student.roll_no, status: @student.status } }
    assert_redirected_to student_url(@student)
  end

  test "should destroy student" do
    assert_difference("Student.count", -1) do
      delete student_url(@student)
    end

    assert_redirected_to students_url
  end
end
