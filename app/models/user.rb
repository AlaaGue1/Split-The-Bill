class User < ApplicationRecord
  has_secure_password

  has_many :trip_participants, dependent: :destroy
  has_many :trips, through: :trip_participants
  has_many :created_trips, class_name: "Trip", foreign_key: :creator_id, dependent: :destroy
  has_many :paid_expenses, class_name: "Expense", foreign_key: :paid_by_id, dependent: :destroy

  has_many :expense_participants, dependent: :destroy
  has_many :shared_expenses, through: :expense_participants, source: :expense

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 6 }
end