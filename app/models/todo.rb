# == Schema Information
#
# Table name: todos
#
#  id         :bigint           not null, primary key
#  completed  :boolean
#  due_date   :date
#  title      :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :uuid
#
class Todo < ApplicationRecord
  scope :pending,   -> { where(completed: false).where("due_date >= ? OR due_date IS NULL", Date.today) }
  scope :completed, -> { where(completed: true) }
  scope :overdue,   -> { where(completed: false).where("due_date < ?", Date.today) }

  validates :title, presence: { message: "ต้องใส่ชื่อ task" }, length: { maximum: 255, message: "ยาวเกินไป (สูงสุด 255 ตัวอักษร)" }
  validates :due_date, presence: { message: "ต้องเลือกวันที่ก่อนสร้าง" }

  validate :due_date_cannot_be_in_the_past, on: :create

  private

  def due_date_cannot_be_in_the_past
    return if due_date.blank?
    errors.add(:due_date, "ไม่สามารถตั้งวันที่ผ่านมาแล้วได้") if due_date < Date.today
  end
end
