class UsersController < ApplicationController
  # enforce login
  before_action :require_login
  
  # load current user
  def show
    @user = current_user
  end
  
  # load current user for edit
  def edit
    @user = current_user
  end
  
  # load current user; update or re-render
  def update
    @user = current_user
    
    if @user.update(user_params)
      redirect_to profile_path, notice: 'Profile updated successfully!'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  private
  
  # permit profile fields
  def user_params
    params.require(:user).permit(:name, :surname, :national_id, :date_of_birth, :phone)
  end
end
