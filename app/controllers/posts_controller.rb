class PostsController < ApplicationController
  before_action :set_post, only: [:show, :destroy, :like]

  def index
    @posts = Post.with_attached_image.order(created_at: :desc)
  end

  def show; end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to @post, notice: "Posted"
    else
      flash.now[:alert] = "Image is required"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "Deleted"
  end

  def like
    @post.increment!(:likes_count)
    redirect_back fallback_location: post_path(@post)
  end

  private
  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:content, :image)
  end
end
