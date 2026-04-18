class Vehicle < ApplicationRecord
  # link to owner
  belongs_to :user
  # related fines
  has_many :fines, dependent: :destroy
  
  # require unique plate
  validates :plate_number, presence: true, uniqueness: true
end
