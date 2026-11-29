class CreateStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :students do |t|
      t.string :roll_no
      t.string :name
      t.integer :age
      t.string :course

      t.timestamps
    end
  end
end
