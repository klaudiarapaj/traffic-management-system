class Api::NotificationsController < ApplicationController
  # list published notifications
  def index
    @notifications = Notification.published.order(created_at: :desc)
    
    respond_to do |format|
      # render json
      format.json { render json: @notifications }
      # render xml
      format.xml { render xml: @notifications }
    end
  end
  
  # load published notification
  def show
    @notification = Notification.published.find(params[:id])
    
    respond_to do |format|
      # render json
      format.json { render json: @notification }
      # render xml
      format.xml { render xml: @notification }
    end
  end
end
