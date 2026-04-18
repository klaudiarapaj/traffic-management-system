class NotificationsController < ApplicationController
  # load latest notifications
  def dashboard
    @notifications = Notification.published.latest.order(created_at: :desc)
  end

  # load all notifications
  def index
    @notifications = Notification.published.order(created_at: :desc)
  end

  # load notification
  def show
    @notification = Notification.published.find(params[:id])
  end
end
