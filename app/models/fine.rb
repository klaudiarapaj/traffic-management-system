class Fine < ApplicationRecord
  # link to vehicle
  belongs_to :vehicle
  
  # validate presence and amount
  validates :reason, presence: true
  validates :place, presence: true
  validates :time_of_issue, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  
  # calculate penalty before save
  before_save :calculate_penalty
  # recalc penalty after load if needed
  after_find :recalculate_penalty_if_needed
  
  # compute penalty_amount based on days passed
  def calculate_penalty
    return if payment_status == 'paid'
    
    days_passed = (Date.current - time_of_issue.to_date).to_i
    
    if days_passed <= 5
      # apply 50% discount (stored as negative penalty)
      discount = amount * 0.5
      self.penalty_amount = -discount
    else
      # apply 2% per day after 5 days
      days_overdue = days_passed - 5
      self.penalty_amount = (amount * 0.02 * days_overdue).round(2)
    end
  end
  
  # check and update penalty_amount only if changed
  def recalculate_penalty_if_needed
    return if payment_status == 'paid'
    
    days_passed = (Date.current - time_of_issue.to_date).to_i
    expected_penalty = if days_passed <= 5
      -(amount * 0.5)
    else
      days_overdue = days_passed - 5
      (amount * 0.02 * days_overdue).round(2)
    end
    
    # update stored penalty if it differs
    if penalty_amount != expected_penalty
      self.penalty_amount = expected_penalty
      save(validate: false) if persisted?
    end
  end
  
  # return amount + penalty
  def total_amount
    amount + penalty_amount
  end
  
  # return discounted amount if within 5 days
  def discounted_amount
    days_passed = (Date.current - time_of_issue.to_date).to_i
    days_passed <= 5 ? amount * 0.5 : amount
  end
  
  # boolean paid check
  def paid?
    payment_status == 'paid'
  end
end
