class CreateRentalmovies < ActiveRecord::Migration[6.1]
  def change
    create_table :rentalmovies do |t|
      
      t.references :movie, null: false, foreign_key: true
      t.references :customer, null: false ,foreign_key: true
      t.timestamps
    end
  end
end
