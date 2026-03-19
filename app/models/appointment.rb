class Appointment
  include Mongoid::Document
  include Mongoid::Timestamps
  
  belongs_to :doctor
  belongs_to :patient

  field :date, type: Date
  field :start_time, type: String  # Format: "HH:MM"
  field :end_time, type: String    # Format: "HH:MM"

  validates :doctor_id, presence: true
  validates :patient_id, presence: true
  validates :date, presence: true
  validates :start_time, presence: true
  validates :end_time, presence: true
  
  validate :time_format_valid
  validate :end_time_after_start_time
  validate :no_appointment_overlap

  private

  def time_format_valid
    [start_time, end_time].each do |time|
      next if time.blank?
      unless time.match?(/^\d{2}:\d{2}$/)
        errors.add(:base, "Time format must be HH:MM")
      end
    end
  end

  def end_time_after_start_time
    return if start_time.blank? || end_time.blank?
    
    if end_time <= start_time
      errors.add(:base, "End time must be after start time")
    end
  end

  def no_appointment_overlap
    return if doctor_id.blank? || date.blank? || start_time.blank? || end_time.blank?
    
    # Check if there's any overlap with existing appointments
    # Overlap occurs if: new_start < existing_end AND new_end > existing_start
    existing = Appointment.where(
      doctor_id: doctor_id,
      date: date
    )
    
    existing = existing.where(:id.ne => id) if id.present?
    
    existing.each do |apt|
      if start_time < apt.end_time && end_time > apt.start_time
        errors.add(:base, "Time slot conflicts with existing appointment")
        break
      end
    end
  end
end
