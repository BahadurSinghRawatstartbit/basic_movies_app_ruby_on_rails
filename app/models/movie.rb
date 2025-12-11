class Movie < ApplicationRecord
  validates :name, presence: true
  validates :director, presence: true
  validates :released_year, presence: true
  has_many :rentalmovies, dependent: :destroy
  belongs_to :genre
end
