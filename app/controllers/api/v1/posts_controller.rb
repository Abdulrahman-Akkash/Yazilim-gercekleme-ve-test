class Api::V1::PostsController < ApplicationController
  # GET /api/v1/posts
  def index
    @posts = Post.all
    render json: @posts
  end

  # GET /api/v1/posts/1
  def show
    @post = Post.find(params[:id])
    render json: @post
  end

  # POST /api/v1/posts
  def create
    @post = Post.new(post_params)
    if @post.save
      render json: @post, status: :created
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end

  private

  # 'author_id' ve 'category_id' ilişkilerini de ekliyoruz
  def post_params
    params.require(:post).permit(:title, :content, :author_id, :category_id)
  end
end