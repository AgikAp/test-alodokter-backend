class PracticeDay
  include Mongoid::Document
  include Mongoid::Timestamps

  field :day, type: String
  field :start_time, type: Time
  field :end_time, type: Time

  belongs_to :doctor
end
