class CommentsController < ApplicationController
  def create
    @comment = current_user.comments.build(comment_params)
    if @comment.save
      flash[:notice] = "Comment posted"
      post = Post.find(comment_params[:post_id])
      redirect_back fallback_location: post
    end
  end

  private

  def comment_params
    params.expect(comment: [ :message, :post_id ])
  end
end
