class PostsController < ApplicationController
  # 新規投稿画面（/posts/new）を表示する
  def new
    @post = Post.new
  end

  # フォームから送られたデータを保存する
  def create
    @post = Current.user.posts.build(post_params)
    
    if @post.save
      redirect_to root_path, notice: "投稿しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # 投稿を削除する
  def destroy
    @post = Current.user.posts.find(params[:id])
    @post.destroy
    redirect_to root_path, notice: "ログを削除しました", status: :see_other
  end

  private

  def post_params
    params.require(:post).permit(:content, :severity)
  end
end
