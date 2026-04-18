class SessionsController < ApplicationController
  # init new user form
  def new
    @user = User.new
  end
  
  # find user; set session or re-render
  def create
    user = User.find_by(email: params[:email])
    
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: 'Successfully logged in!'
    else
      flash.now[:alert] = 'Invalid email or password'
      render :new, status: :unprocessable_entity
    end
  end
  
  # clear session; redirect
  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: 'Successfully logged out!'
  end

  # handle omniauth callback; create/find user; set session
  def omniauth
    auth = request.env["omniauth.auth"]

    if auth.present?
      user = User.from_omniauth(auth)
      session[:user_id] = user.id
      redirect_to root_path, notice: "Successfully signed in with #{auth.provider.to_s.titleize}!"
    else
      redirect_to login_path, alert: "Authentication data was not provided."
    end
  rescue StandardError => e
    Rails.logger.error("OmniAuth error: #{e.class} - #{e.message}")
    redirect_to login_path, alert: "There was a problem signing you in. Please try again."
  end

  # handle omniauth failure
  def omniauth_failure
    redirect_to login_path, alert: "Authentication failed. Please try again or use email/password."
  end
end
