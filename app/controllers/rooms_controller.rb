class RoomsController < ApplicationController
  before_action :set_room, only: [:show, :edit, :update, :destroy]


  def index
  @rooms = current_user.rooms.order(created_at: :desc)
end

  def create
    @room = current_user.rooms.build(room_params)
    @room.area = detect_area(@room.address)

    if @room.save
      redirect_to @room, notice: '施設を登録しました'
    else
      render :new
    end
  end

  def new
  @room = current_user.rooms.build
end

def search
  @rooms = Room.all

  if params[:area].present?
    @rooms = @rooms.where(area: params[:area])
  end

  if params[:keyword].present?
    @rooms = @rooms.where("name LIKE ? OR description LIKE ?", "%#{params[:keyword]}%", "%#{params[:keyword]}%")
  end
end

  def update
    if @room.update(room_params)
      @room.update(area: detect_area(@room.address)) # 更新時も自動反映
      redirect_to @room, notice: '施設を更新しました'
    else
      render :edit
    end
  end

  private

  def set_room
  @room = Room.find(params[:id])
end

  def room_params
    params.require(:room).permit(:name, :description, :price, :address, images: [])
  end

def detect_area(address)
  return nil unless address.present?

  case address
  when /北海道/
    "北海道"
  when /東京都/
    "東京都"
  when /京都府/
    "京都府"
  when /大阪府/
    "大阪府"
  else
    nil
  end
end
end