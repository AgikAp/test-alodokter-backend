class TimeSlot
  include Mongoid::Document
  include Mongoid::Timestamps
  field :time, type: Time

  belongs_to :practice_day
end
