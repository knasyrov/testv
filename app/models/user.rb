class User < ApplicationRecord
  has_secure_password

  has_many :posts, dependent: :destroy

  validates :email,
    presence: true,
    format: { with: URI::MailTo::EMAIL_REGEXP },
    uniqueness: true

  normalizes :email, with: ->(e) { e.strip.downcase }
end

=begin

BASE_URL = 'http://localhost:3000'
auth_url = [BASE_URL, '/auth/login'].join('/').gsub('//', '/')
login_data = {
  email: 'admin@example.com',
  password: 'changeme'
}
begin
  RestClient.post(auth_url, { auth: login_data })
rescue RestClient::MovedPermanently,
       RestClient::Found,
       RestClient::BadRequest,
       RestClient::TemporaryRedirect => err
  err.response.follow_redirection
end

=end