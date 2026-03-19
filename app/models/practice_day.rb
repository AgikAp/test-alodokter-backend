class PracticeDay
  include Mongoid::Document
  include Mongoid::Timestamps

  field :day, type: String

  embedded_in :doctor
  embeds_many :time_slots, cascade_callbacks: true
end