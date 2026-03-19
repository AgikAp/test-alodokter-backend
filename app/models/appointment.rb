class Appointment
  include Mongoid::Document
  include Mongoid::Timestamps
  belongs_to :doctor
  belongs_to :patient
  belongs_to :time_slot
end
