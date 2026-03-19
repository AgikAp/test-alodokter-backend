class AppointmentCreationError < StandardError
  attr_reader :errors

  def initialize(errors)
    @errors = errors
    super("Appointment creation failed")
  end
end
