class FacilitiesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_facility, only: [:edit, :update, :destroy]

  def index
    @facilities = current_user.facilities
  end

def new
  @facility = current_user.facilities.new
end

def create
  @facility = current_user.facilities.new(facility_params)
  if @facility.save
    redirect_to user_facilities_path(current_user), notice: "施設を登録しました"
  else
    render :new
  end
end

  def edit
  end

  def update
    if @facility.update(facility_params)
      redirect_to user_facilities_path(current_user), notice: "施設を更新しました"
    else
      render :edit
    end
  end

  def destroy
    @facility.destroy
    redirect_to user_facilities_path(current_user), notice: "施設を削除しました"
  end

  private

  def set_facility
    @facility = current_user.facilities.find(params[:id])
  end

  def facility_params
    params.require(:facility).permit(:name, :detail, :price, :address, images: [])
  end
end