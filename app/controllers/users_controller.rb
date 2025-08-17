class UsersController < ApplicationController
before_action :set_user, only: [:edit, :update, :show]
  before_action :set_current_user, only: [:profile_edit, :profile_update, :account_edit, :account_update]
  def new
    @user = User.new
  end

  def index
    @users = User.all
  end

  def show
    @user = User.find(params[:id])
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to @user, notice: "登録完了しました。"
    else
      render :new
    end
  end

  def show
    # アカウントページ表示
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to @user, notice: "ユーザー情報を更新しました。"
    else
      render :edit
    end
  end

  # プロフィール編集
  def profile_edit
  end

  def profile_update
    if @user.update(profile_params)
      redirect_to @user, notice: "プロフィールを更新しました。"
    else
      render :profile_edit
    end
  end

  # アカウント情報編集（メール・パスワード）
  def account_edit
  end

  def account_update
    if @user.update(account_params)
      redirect_to @user, notice: "アカウント情報を更新しました。"
    else
      render :account_edit
    end
  end

  private

   def set_user
     @user = User.find(params[:id])
   end

   def user_params
     params.require(:user).permit(:name, :email, :password, :password_confirmation)
   end

   def profile_params
     params.require(:user).permit(:icon, :name, :introduction)
   end

   def account_params
    params.require(:user).permit(:email, :password, :password_confirmation)
   end

  def set_current_user
  @user = current_user
  end
end