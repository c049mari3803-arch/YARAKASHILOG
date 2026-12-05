class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    # そのユーザーの投稿を新しい順に取得
    @posts = @user.posts.order(created_at: :desc)
  end

  def edit
    @user = Current.user
  end

  def update
    @user = Current.user
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "プロフィールを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:username, :bio, :avatar)
  end
end
