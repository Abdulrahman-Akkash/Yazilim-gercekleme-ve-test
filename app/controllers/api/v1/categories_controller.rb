class Api::V1::CategoriesController < ApplicationController
  # GET /api/v1/categories
  def index
    @categories = Category.all
    render json: @categories
  end

  # POST /api/v1/categories
  def create
    @category = Category.new(category_params)
    if @category.save
      render json: @category, status: :created
    else
      render json: @category.errors, status: :unprocessable_entity
    end
  end

  private

  # Strong Parameters: Güvenlik için sadece 'name' alanına izin ver
  def category_params
    params.require(:category).permit(:name)
  end
end