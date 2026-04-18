class Admin::NotificationsController < ApplicationController
  # enforce login
  before_action :require_login
  # enforce admin
  before_action :require_admin
  
  # load notifications
  def index
    @notifications = Notification.all.order(created_at: :desc)
  end
  
  # load notification
  def show
    @notification = Notification.find(params[:id])
  end
  
  # init notification
  def new
    @notification = Notification.new
  end
  
  # build notification; save or re-render
  def create
    @notification = Notification.new(notification_params)
    
    if @notification.save
      redirect_to admin_notifications_path, notice: 'Notification created successfully!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  # load notification for edit
  def edit
    @notification = Notification.find(params[:id])
  end
  
  # load notification; update or re-render
  def update
    @notification = Notification.find(params[:id])
    
    if @notification.update(notification_params)
      redirect_to admin_notifications_path, notice: 'Notification updated successfully!'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  # load notification; destroy and redirect
  def destroy
    @notification = Notification.find(params[:id])
    @notification.destroy
    redirect_to admin_notifications_path, notice: 'Notification deleted successfully!'
  end
  
  # load notification; mark published
  def publish
    @notification = Notification.find(params[:id])
    @notification.update(published: true)
    redirect_to admin_notifications_path, notice: 'Notification published!'
  end
  
  private
  
  # permit fields from form
  def notification_params
    params.require(:notification).permit(:subject, :body, :published)
  end
end
