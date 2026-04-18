class VehiclesController < ApplicationController
  # enforce login
  before_action :require_login
  
  # load current user's vehicles
  def index
    @vehicles = current_user.vehicles
  end
  
  # load a single vehicle
  def show
    @vehicle = current_user.vehicles.find(params[:id])
  end
end
