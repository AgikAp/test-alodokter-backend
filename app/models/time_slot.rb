class TimeSlot
  include Mongoid::Document
  include Mongoid::Timestamps

  field :time, type: String

  belongs_to :practice_day
end