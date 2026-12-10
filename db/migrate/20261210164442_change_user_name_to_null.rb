class ChangeUserNameToNull < ActiveRecord::Migration[8.1]
  def change
    change_column_null :users, :user_name, true
  end
end
