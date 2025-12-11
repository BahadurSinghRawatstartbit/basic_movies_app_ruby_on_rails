class CreateCustomers < ActiveRecord::Migration[6.1]
  def change
    create_table :customers do |t|
      t.string :name
      t.date :dob
      t.references :membership, null: false, foreign_key: true
      t.timestamps
    end
  end
end
