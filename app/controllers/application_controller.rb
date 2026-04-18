class ApplicationController < ActionController::Base
  # set modern browser policy
  allow_browser versions: :modern

  # cache when importmap changes
  stale_when_importmap_changes
  
  # expose helpers to views
  helper_method :current_user, :logged_in?, :google_sso_configured?

  # check google sso env
  def google_sso_configured?
    ENV["GOOGLE_CLIENT_ID"].present? && ENV["GOOGLE_CLIENT_SECRET"].present?
  end

  private
  
  # load current user from session
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  
  # return login boolean
  def logged_in?
    !!current_user
  end
  
  # redirect unless logged in
  def require_login
    unless logged_in?
      redirect_to login_path, alert: 'You must be logged in to access this page'
    end
  end
  
  # redirect unless admin
  def require_admin
    unless current_user && current_user.role == 'administrator'
      redirect_to root_path, alert: 'You must be an administrator to access this page'
    end
  end
end

