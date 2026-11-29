require "test_helper"

class StudentTest < ActiveSupport::TestCase
  test "requires identifying details" do
    student = Student.new
    assert_not student.valid?
    assert_includes student.errors.attribute_names, :name
  end

  test "roll number must be unique regardless of case" do
    existing = Student.create!(roll_no: "STU-101", name: "Existing", course: "Math")
    duplicate = Student.new(roll_no: existing.roll_no.upcase, name: "Another", course: "Math")
    assert_not duplicate.valid?
    assert_includes duplicate.errors.attribute_names, :roll_no
  end

  test "normalizes roll numbers and email addresses" do
    student = Student.new(roll_no: "  stu-003 ", name: "Taylor", course: "Math", email: " TAYLOR@EXAMPLE.COM ")
    student.valid?
    assert_equal "STU-003", student.roll_no
    assert_equal "taylor@example.com", student.email
  end

  test "rejects ages outside a human range" do
    student = Student.new(roll_no: "STU-004", name: "Taylor", course: "Math", age: 150)
    assert_not student.valid?
    assert_includes student.errors.attribute_names, :age
  end
end
