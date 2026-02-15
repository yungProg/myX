class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :np1, only: [ :index, :show ]

  def index
    @posts = np1.all
  end

  def show
    @post = np1.find(params[:id])
    @comments = @post.comments.includes(:user)
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      flash[:notice] = "Post created successfully"
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def post_params
    params.expect(post: [ :content, images: [] ])
  end

  def np1
    Post.includes(:comments, :likers, author: [ :profile ])
  end
end
