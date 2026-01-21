class User < ApplicationRecord
  has_secure_password

  enum rol: {
    admin: 'admin',
    seller: 'seller'
  }

  validates :nombre, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :rol, inclusion: { in: roles.keys }
end
