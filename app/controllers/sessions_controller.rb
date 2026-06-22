class SessionsController < ApplicationController
  def new
  end
#authenticating users
  def create
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])
      if user.status == "Active"
        session[:user_id] = user.id
        session[:first_name] = user.first_name
        session[:is_admin] = user.is_admin
        if session[:is_admin]
          redirect_to admin_path, notice: "Logged in successfully!"
        else
          redirect_to userhome_path, notice: "Logged in successfully!"
        end
      elsif user.status == "Banned" || user.status == "Suspended"     #if admin banded or suspended user shows please contact admin when trying to log in 
        flash.now[:error] = "Your account has been #{user.status}. Please contact the administrator."
        render 'new'
      else
        flash.now[:error] = "Invalid email or password. Please try again."
        render 'new'
      end
    else
      flash.now[:error] = "Invalid email or password. Please try again."
      render 'new'
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Logged out successfully!"
  end
end
