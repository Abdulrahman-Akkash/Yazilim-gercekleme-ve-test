class Api::V1::ProfilesController < ApplicationController
  # GET /api/v1/profiles
  def index
    @profiles = Profile.all
    render json: @profiles
  end

  # GET /api/v1/profiles/1
  def show
    @profile = Profile.find(params[:id])
    render json: @profile
  end
end