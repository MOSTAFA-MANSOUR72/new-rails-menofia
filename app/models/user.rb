class User < ApplicationRecord
  validates :name, presence: true
  validates :dob, presence: true
  validates :phone, presence: true, numericality: { only_integer: true }
  validates :email, presence: true, uniqueness: true, 
  format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
end
