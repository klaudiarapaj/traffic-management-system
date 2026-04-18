class FinesController < ApplicationController
  # enforce login
  before_action :require_login
  
  # load vehicle; load fines; recalc penalties
  def index
    @vehicle = current_user.vehicles.find(params[:vehicle_id])
    @fines = @vehicle.fines.order(created_at: :desc)
    @fines.each(&:recalculate_penalty_if_needed)
  end
  
  # load vehicle; load fine; recalc penalty
  def show
    @vehicle = current_user.vehicles.find(params[:vehicle_id])
    @fine = @vehicle.fines.find(params[:id])
    @fine.recalculate_penalty_if_needed
  end
  
  # load vehicle; load fine; recalc penalty (before pay view)
  def pay
    @vehicle = current_user.vehicles.find(params[:vehicle_id])
    @fine = @vehicle.fines.find(params[:id])
    @fine.recalculate_penalty_if_needed
  end
  
  # load vehicle; load fine; mark paid or re-render
  def process_payment
    @vehicle = current_user.vehicles.find(params[:vehicle_id])
    @fine = @vehicle.fines.find(params[:id])
    
    if @fine.update(payment_status: 'paid')
      redirect_to vehicle_fine_path(@vehicle, @fine), notice: 'Payment processed successfully!'
    else
      render :pay, status: :unprocessable_entity
    end
  end
end
