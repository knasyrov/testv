class ApplicationController < ActionController::API
  def login(user)
    Current.user = user
    reset_session
    session[:user_id] = user.id
  end

  def logout(user) 
    Current.user = nil
    reset_session
  end  
end
