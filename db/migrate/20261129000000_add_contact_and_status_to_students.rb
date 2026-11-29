class AddContactAndStatusToStudents < ActiveRecord::Migration[8.1]
  def change
    add_column :students, :email, :string
    add_column :students, :phone, :string
    add_column :students, :status, :string, null: false, default: "active"
    add_index :students, :email, unique: true
    add_index :students, :roll_no, unique: true
    add_index :students, :status
  end
end
