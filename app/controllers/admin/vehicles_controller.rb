class Admin::VehiclesController < ApplicationController
  # enforce login
  before_action :require_login
  # enforce admin
  before_action :require_admin
  
  # load vehicles (include user)
  def index
    @vehicles = Vehicle.includes(:user).all.order(created_at: :desc)
  end
  
  # load vehicle
  def show
    @vehicle = Vehicle.find(params[:id])
  end
  
  # init vehicle; load individual users
  def new
    @vehicle = Vehicle.new
    @users = User.where(role: 'individual')
  end
  
  # build vehicle; save or re-render
  def create
    @vehicle = Vehicle.new(vehicle_params)
    
    if @vehicle.save
      redirect_to admin_vehicles_path, notice: 'Vehicle created successfully!'
    else
      @users = User.where(role: 'individual')
      render :new, status: :unprocessable_entity
    end
  end
  
  # load vehicle; load individual users
  def edit
    @vehicle = Vehicle.find(params[:id])
    @users = User.where(role: 'individual')
  end
  
  # load vehicle; update or re-render
  def update
    @vehicle = Vehicle.find(params[:id])
    
    if @vehicle.update(vehicle_params)
      redirect_to admin_vehicles_path, notice: 'Vehicle updated successfully!'
    else
      @users = User.where(role: 'individual')
      render :edit, status: :unprocessable_entity
    end
  end
  
  # load vehicle; destroy and redirect
  def destroy
    @vehicle = Vehicle.find(params[:id])
    @vehicle.destroy
    redirect_to admin_vehicles_path, notice: 'Vehicle deleted successfully!'
  end
  
  private
  
  # permit fields from form
  def vehicle_params
    params.require(:vehicle).permit(:plate_number, :vehicle_type, :make, :year, :user_id)
  end
end
