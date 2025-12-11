class Membership < ApplicationRecord
  
  validates :membership_type, presence: true
  has_many :customer, dependent: :destroy
end
