class UsersController < ApplicationController
  before_action :correct_user, only: [:show]
  skip_before_action :login_required, only: [:new, :create]

  def new
    @user = User.new
  end

  def create
  @user = User.new(user_params)
  
  if @user.save
    UserMailer.registration_confirmation(@user).deliver_later
    redirect_to @user, notice: 'User was successfully created.'
  else
    render :new
  end
end

  def show
    @user = User.find(params[:id])
  end

  private

  def user_params
    # Add :profile_image to permitted parameters
    params.require(:user).permit(
      :name, 
      :email, 
      :password, 
      :password_confirmation,
      :profile_image  # Added for Active Storage
    )
  end

  def correct_user
    @user = User.find(params[:id])
    redirect_to current_user unless current_user?(@user)
  end
end