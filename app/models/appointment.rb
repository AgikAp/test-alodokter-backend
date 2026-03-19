class Appointment
  include Mongoid::Document
  include Mongoid::Timestamps
  
  belongs_to :doctor
  belongs_to :patient
  belongs_to :time_slot

  field :date, type: Date

  validates :doctor_id, presence: true
  validates :patient_id, presence: true
  validates :time_slot_id, presence: true
  validates :date, presence: true
  
  validate :time_slot_exists
  validate :no_appointment_overlap

  private

  def time_slot_exists
    return if time_slot_id.blank?
    
    time_slot = TimeSlot.find(time_slot_id)
    errors.add(:base, "Time slot not found") if time_slot.blank?
  rescue Mongoid::Errors::DocumentNotFound
    errors.add(:base, "Time slot not found")
  end

  def no_appointment_overlap
    return if time_slot_id.blank? || date.blank?
    
    # Check if there's already an appointment for this doctor on this date and time
    existing = Appointment.where(
      doctor_id: doctor_id,
      time_slot_id: time_slot_id,
      date: date
    )
    
    existing = existing.where(:id.ne => id) if id.present?
    
    errors.add(:base, "Time slot is already booked for this date") if existing.exists?
  end
end
