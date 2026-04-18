class Api::FinesController < ApplicationController
  # list fines; include vehicle
  def index
    @fines = Fine.includes(:vehicle).all.order(created_at: :desc)
    
    # recalc penalties
    @fines.each { |fine| fine.save if fine.changed? }
    
    respond_to do |format|
      # render json with extra fields
      format.json { 
        render json: @fines.map { |fine| 
          fine.as_json.merge(
            penalty_amount: fine.penalty_amount,
            total_amount: fine.total_amount,
            vehicle_plate: fine.vehicle.plate_number
          )
        }
      }
      # render xml
      format.xml { render xml: @fines }
    end
  end
  
  # load fine; recalc penalty
  def show
    @fine = Fine.find(params[:id])
    @fine.save if @fine.changed?
    
    respond_to do |format|
      # render json with extra fields
      format.json { 
        render json: @fine.as_json.merge(
          penalty_amount: @fine.penalty_amount,
          total_amount: @fine.total_amount,
          vehicle_plate: @fine.vehicle.plate_number
        )
      }
      # render xml
      format.xml { render xml: @fine }
    end
  end
end
