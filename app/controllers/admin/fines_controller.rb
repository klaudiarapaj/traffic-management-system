class Admin::FinesController < ApplicationController
  # enforce login
  before_action :require_login
  # enforce admin
  before_action :require_admin
  
  # load fines; recalc penalties
  def index
    @fines = Fine.includes(:vehicle).all.order(created_at: :desc)
    @fines.each(&:recalculate_penalty_if_needed)
  end
  
  # load fine; recalc penalty
  def show
    @fine = Fine.find(params[:id])
    @fine.recalculate_penalty_if_needed
  end
  
  # init fine; load vehicles
  def new
    @fine = Fine.new
    @vehicles = Vehicle.all
  end
  
  # build fine; save or re-render
  def create
    @fine = Fine.new(fine_params)
    
    if @fine.save
      redirect_to admin_fines_path, notice: 'Fine created successfully!'
    else
      @vehicles = Vehicle.all
      render :new, status: :unprocessable_entity
    end
  end
  
  # load fine; load vehicles
  def edit
    @fine = Fine.find(params[:id])
    @vehicles = Vehicle.all
  end
  
  # load fine; update or re-render
  def update
    @fine = Fine.find(params[:id])
    
    if @fine.update(fine_params)
      redirect_to admin_fines_path, notice: 'Fine updated successfully!'
    else
      @vehicles = Vehicle.all
      render :edit, status: :unprocessable_entity
    end
  end
  
  # load fine; destroy and redirect
  def destroy
    @fine = Fine.find(params[:id])
    @fine.destroy
    redirect_to admin_fines_path, notice: 'Fine deleted successfully!'
  end
  
  private
  
  # permit fields from form
  def fine_params
    params.require(:fine).permit(:reason, :place, :time_of_issue, :amount, :payment_status, :vehicle_id)
  end
end
