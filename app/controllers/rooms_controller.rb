class RoomsController < ApplicationController
  before_action :set_room, only: [:show, :edit, :update, :destroy]

  # 一覧
  def index
    @rooms = current_user.rooms.order(created_at: :desc)
  end

  # 新規作成フォーム
  def new
    @room = current_user.rooms.build
  end

  # 作成処理
  def create
    @room = current_user.rooms.build(room_params)
    @room.area = detect_area(@room.address)

    if @room.save
      redirect_to @room, notice: '施設を登録しました'
    else
      render :new
    end
  end

  # 検索
  def search
    @rooms = Room.all

    # エリア検索（住所またはareaカラムのどちらでもあいまい検索）
    if params[:area].present?
      @rooms = @rooms.where("address LIKE ? OR area LIKE ?", "%#{params[:area]}%", "%#{params[:area]}%")
    end

    # キーワード検索
    if params[:keyword].present?
      @rooms = @rooms.where("name LIKE ? OR description LIKE ?", "%#{params[:keyword]}%", "%#{params[:keyword]}%")
    end
  end

  # 更新処理
  def update
    if @room.update(room_params)
      # 更新時も自動でareaを反映
      @room.update(area: detect_area(@room.address))
      redirect_to @room, notice: '施設を更新しました'
    else
      render :edit
    end
  end

  private

  # room取得
  def set_room
    @room = Room.find(params[:id])
  end

  # Strong Parameters
  def room_params
    params.require(:room).permit(:name, :description, :price, :address, images: [])
  end

  # 住所からエリアを判定して固定
  def detect_area(address)
    return nil unless address.present?

    case address
    when /北海道/
      "北海道"
    when /京都府|京都市/
      "京都府"
    when /東京都|東京/
      "東京都"
    when /大阪府|大阪市/
      "大阪府"
    else
      nil
    end
  end
end