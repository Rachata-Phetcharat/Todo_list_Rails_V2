class AddColumnToTodos < ActiveRecord::Migration[8.1]
  def change
    add_column :todos, :user_id, :uuid
  end
end
