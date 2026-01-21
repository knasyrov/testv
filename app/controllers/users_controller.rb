class UsersController < ApplicationController
  #require_authentication
  skip_before_action :authenticate_user, only: [ :create ]
  before_action :set_user, only: %i[ show update destroy ]

  def index
    @users = User.all.map {|e| e.as_json.except('password_digest')}

    render json: @users
  end

  def show
    render json: @user.as_json.except('password_digest')
  end

  def create
=begin
    @user = User.new(user_params)

    if @user.save
      render json: @user, status: :created, location: @user
    else
      render json: @user.errors, status: :unprocessable_content
    end
=end
    Rails.logger.debug "Params: #{params.inspect}"
    user = User.new(user_params)

    if user.save
      token = JsonWebToken.encode(user_id: user.id)

      render json: user,
             serializer: UserSerializer,
             meta: { token: token },
             status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def me
    render json: @current_user, serializer: UserSerializer
  end

  def update
    if @user.update(user_params)
      render json: @user
    else
      render json: @user.errors, status: :unprocessable_content
    end
  end

  def destroy
    @user.destroy!
  end

  private
    def set_user
      @user = User.find(params.expect(:id))
    end

    def user_params
      params.expect(user: [ :email, :password ])
    end
end
