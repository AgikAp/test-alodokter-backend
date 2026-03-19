class Doctor
  include Mongoid::Document
  include Mongoid::Timestamps
  belongs_to :user
  embeds_many :practice_days, cascade_callbacks: true
end
