require "test_helper"

class NoteTest < ActiveSupport::TestCase
  test "requires title and content" do
    note = Note.new
    assert_not note.valid?
    assert_includes note.errors.attribute_names, :title
    assert_includes note.errors.attribute_names, :content
  end

  test "accepts a complete note" do
    note = Note.new(title: "Revision", content: "Review chapter one.")
    assert_predicate note, :valid?
  end
end
