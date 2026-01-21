class SessionsController < ApplicationController
  def create
    if user = User.authenticate_by(email: params[:email], password: params[:password])
      login user
      render json: :ok
    else
      render json: :ok, status: :unprocessable_entity
    end
  end

  def destroy
    logout current_user
    render json: :ok
  end
end
