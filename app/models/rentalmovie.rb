class Rentalmovie < ApplicationRecord
  
  belongs_to :movie
  belongs_to :customer
  
end
