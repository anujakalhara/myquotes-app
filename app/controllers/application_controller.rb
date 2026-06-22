class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  helper_method :current_user, :logged_in?, :is_administrator?
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
  def logged_in?
    !current_user.nil?
  end
  def is_administrator? 
    session[:is_admin]    #check current user is admin 
  end

private
  def require_login     #redirect to login if user try to acess resorces doen't have acess to public
    unless logged_in?
    flash[:error] = "You are not permitted to access this resource"
    redirect_to login_path
    end
  end
end
