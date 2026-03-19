class TimeSlot
  include Mongoid::Document
  include Mongoid::Timestamps

  field :time, type: String

  embedded_in :practice_day
end