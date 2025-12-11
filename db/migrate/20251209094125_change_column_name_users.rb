class ChangeColumnNameUsers < ActiveRecord::Migration[6.1]
  def change
    remove_column :users, :description, :string
    add_column :users, :email, :string
  end
end
