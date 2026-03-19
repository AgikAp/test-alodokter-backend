# frozen_string_literal: true

class AppointmentsController < ApplicationController
  before_action :authorize_patient!, only: [:create]

  def create
    patient = Patient.find_by(user_id: current_user.id)
    raise PatientNotFoundError if patient.nil?

    appointment = Appointment.new(appointment_params)
    appointment.patient_id = patient.id

    raise AppointmentCreationError.new(appointment.errors.full_messages) unless appointment.save

    render_success(
      data: appointment,
      message: "Appointment created successfully",
      status: :created
    )
  end

  private

  def appointment_params
    params.permit(:doctor_id, :time_slot_id, :date)
  end
end
