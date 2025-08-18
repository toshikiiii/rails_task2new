class ReservationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_room, only: [:new, :create, :confirm, :show]

  def index
    if params[:room_id] # 部屋ごとの予約一覧
      @room = Room.find(params[:room_id])
      @reservations = @room.reservations
    else # ユーザーごとの予約一覧
      @reservations = current_user.reservations
    end
  end

  def new
    @reservation = Reservation.new
  end

  def show
    @reservation = current_user.reservations.find(params[:id])
    @room = @reservation.room
  end

  def confirm
    @reservation = current_user.reservations.new(reservation_params)
    @reservation.room = @room
    @reservation.valid?  
  end

 def create
  @room = Room.find(params[:room_id])
  @reservation = current_user.reservations.build(reservation_params)
  @reservation.room = @room

  if @reservation.save
    redirect_to @reservation, notice: "予約が保存されました"
  else
    render :new
  end
end
  private

  def set_room
    @room = Room.find(params[:room_id]) if params[:room_id].present?
  end

  def reservation_params
    params.require(:reservation).permit(:room_id, :start_date, :end_date, :guest_count)
  end
end