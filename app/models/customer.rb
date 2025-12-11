class Customer < ApplicationRecord

  belongs_to :membership
  
  has_many :rentalmovies, dependent: :destroy
  validates :name, presence: true ,length: { minimum: 3, maximum: 20 }
  validates :dob, presence: true
  validate  :must_be_at_least_18

  private

  def must_be_at_least_18
    return if dob.blank?

    if dob > 18.years.ago.to_date
      errors.add(:dob, "You must be at least 18 years old.")
    end
  end
end
