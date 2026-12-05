class PagesController < ApplicationController
  allow_unauthenticated_access only: [ :top, :about ]
  def top
    if authenticated?
      @posts = Post.includes(:user).order(created_at: :desc)
      @post = Post.new
      render :top_timeline, layout: "application"
    else
    render layout: "top_layout"
    end
  end

  def about
  end
end
