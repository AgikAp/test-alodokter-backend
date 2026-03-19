# frozen_string_literal: true

class AppointmentController < ApplicationController
  before_action :authorize_patient!, only: [:create]

  def create
    appointment = Appointment.create!(appointment_params)

    render_success(
      data: {
        appointment: appointment,
        patient: appointment.patient,
        doctor: appointment.doctor,
        time: appointment.time_slot,
      },
      status: :created
    )
  end

  private

  def appointment_params
    params.permit(:doctor_id, :patient_id, :time_slot_id)
  end
end
