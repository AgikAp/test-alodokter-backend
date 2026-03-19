class Appointment
  include Mongoid::Document
  include Mongoid::Timestamps
  field :start_time, type: Time
  field :end_time, type: Time
  belongs_to :doctor
  belongs_to :patient
end
