class Room < ApplicationRecord
  belongs_to :user
  has_many_attached :images
  has_many :reservations, dependent: :destroy

  validates :name, :description, :price, :address, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 1 }
  validates :area, presence: true

  # 住所からareaを自動設定
  before_validation :set_area_from_address

  private

  def set_area_from_address
    return if address.blank?

    case address
    when /\A北海道/
      self.area = "北海道"
    when /\A東京都/
      self.area = "東京"
    when /\A京都府/
      self.area = "京都"
    when /\A大阪府/
      self.area = "大阪"
    else
      self.area = nil
    end
  end
end