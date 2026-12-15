class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  has_many :server_monitors, dependent: :destroy

  validates :email_address,
            presence: true,
            uniqueness: { case_insensitive: true }

  validates :password,
            length: { minimum: 8 },
            if: -> { password.present? }
end
