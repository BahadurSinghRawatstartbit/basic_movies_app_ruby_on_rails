class FixMovieGenreColumn < ActiveRecord::Migration[6.1]
  def change
    
      
    remove_foreign_key :movies, column: :gener_id if foreign_key_exists?(:movies, column: :gener_id)
    remove_column :movies, :gener_id if column_exists?(:movies, :gener_id)

    add_reference :movies, :genre, null: true, foreign_key: true
  

  end
end
