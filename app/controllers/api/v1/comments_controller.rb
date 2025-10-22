class Api::V1::CommentsController < ApplicationController
  # GET /api/v1/comments
  def index
    @comments = Comment.all
    render json: @comments
  end

  # POST /api/v1/comments
  def create
    @comment = Comment.new(comment_params)
    if @comment.save
      render json: @comment, status: :created
    else
      render json: @comment.errors, status: :unprocessable_entity
    end
  end

  private

  # 'author_id' ve 'post_id' ilişkilerini ekliyoruz
  def comment_params
    params.require(:comment).permit(:body, :author_id, :post_id)
  end
end