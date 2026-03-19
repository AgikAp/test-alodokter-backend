class Doctor
  include Mongoid::Document
  include Mongoid::Timestamps
  belongs_to :user
  has_many :practice_days, dependent: :destroy
end
