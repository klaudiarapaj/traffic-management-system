class Notification < ApplicationRecord
  # require subject and body
  validates :subject, presence: true
  validates :body, presence: true
  
  # published records
  scope :published, -> { where(published: true) }
  # last 7 days
  scope :latest, -> { where('created_at >= ?', 7.days.ago) }
end
