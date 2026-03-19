class User
  include Mongoid::Document
  include Mongoid::Timestamps
  include ActiveModel::SecurePassword

  field :name, type: String
  field :email, type: String
  field :role, type: String

  field :password_digest, type: String
  has_secure_password

  index({ email: 1 }, { unique: true })

  validates :email, presence: true, uniqueness: true
end
