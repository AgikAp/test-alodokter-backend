class PracticeDay
  include Mongoid::Document
  include Mongoid::Timestamps

  field :day, type: String

  belongs_to :doctor
  has_many :time_slots, dependent: :destroy
end
