class LikesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post
  def create
    @post.likes.create(liker: current_user)
    render partial: "posts/shared/liked", locals: { post: @post }
  end

  def destroy
    @like = @post.likes.find_by(liker: current_user)
    @like.destroy
    render partial: "posts/shared/unliked", locals: { post: @post }
  end

  def set_post
    @post = Post.find(params[:post_id])
  end
end
