class Api::Admin::FinesController < ApplicationController
  before_action :require_login
  before_action :require_admin
  
  # load user; load fines
  def user_fines
    user = User.find(params[:user_id])
    @fines = Fine.joins(:vehicle).where(vehicles: { user_id: user.id })
    
    # recalc penalties
    @fines.each { |fine| fine.save if fine.changed? }
    
    respond_to do |format|
      format.json { 
        render json: @fines.map { |fine| 
          fine.as_json.merge(
            penalty_amount: fine.penalty_amount,
            total_amount: fine.total_amount,
            vehicle_plate: fine.vehicle.plate_number
          )
        }
      }
      format.xml { render xml: @fines }
    end
  end
  
  # load fine; ensure penalty before payment
  def pay
    @fine = Fine.find(params[:id])
    
    # recalc penalty
    @fine.save if @fine.changed?
    
    if @fine.update(payment_status: 'paid')
      respond_to do |format|
        format.json { 
          render json: { 
            status: 'success', 
            message: 'Fine paid successfully', 
            fine: @fine.as_json.merge(
              penalty_amount: @fine.penalty_amount,
              total_amount: @fine.total_amount,
              vehicle_plate: @fine.vehicle.plate_number
            )
          } 
        }
        format.xml { render xml: { status: 'success', message: 'Fine paid successfully', fine: @fine } }
      end
    else
      respond_to do |format|
        format.json { render json: { status: 'error', errors: @fine.errors.full_messages }, status: :unprocessable_entity }
        format.xml { render xml: { status: 'error', errors: @fine.errors.full_messages }, status: :unprocessable_entity }
      end
    end
  end
end
