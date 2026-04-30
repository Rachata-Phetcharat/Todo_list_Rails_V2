class CreateTodos < ActiveRecord::Migration[8.1]
  def change
    create_table :todos do |t|
      t.string :title
      t.boolean :completed
      t.date :due_date

      t.timestamps
    end
  end
end
