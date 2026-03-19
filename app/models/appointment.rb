class Appointment
  include Mongoid::Document
  include Mongoid::Timestamps
  
  belongs_to :doctor
  belongs_to :patient
  belongs_to :time_slot

  validates :doctor_id, presence: true
  validates :patient_id, presence: true
  validates :time_slot_id, presence: true
  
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
    return if time_slot_id.blank?
    
    existing = Appointment.where(time_slot_id: time_slot_id)
    existing = existing.where(:id.ne => id) if id.present?
    
    errors.add(:base, "Time slot is already booked") if existing.exists?
  end
end
