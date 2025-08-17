class HomeController < ApplicationController
  def index
    # トップページの処理を書く
    @rooms = Room.limit(5).order(created_at: :desc)
  end
end