class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :start_date, :end_date, :guest_count, presence: true
  validates :guest_count, numericality: { greater_than: 0, message: "は1以上にしてください" }
  validate :start_date_cannot_be_in_the_past
  validate :end_date_after_start_date
  
def total_price
  return 0 unless room && start_date.present? && end_date.present? && guest_count.to_i > 0
  room.price * ((end_date - start_date).to_i) * guest_count.to_i
end

  private

  def start_date_cannot_be_in_the_past
    return if start_date.blank?
    errors.add(:start_date, "は今日以降の日付を選択してください") if start_date < Date.today
  end

  def end_date_after_start_date
    return if start_date.blank? || end_date.blank?
    errors.add(:end_date, "はチェックイン日より後の日付にしてください") if end_date <= start_date
  end
end