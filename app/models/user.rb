class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  has_many :posts

  validates :email,
    presence: true,
    format: { with: URI::MailTo::EMAIL_REGEXP },
    uniqueness: true

  normalizes :email, with: ->(e) { e.strip.downcase }
end
