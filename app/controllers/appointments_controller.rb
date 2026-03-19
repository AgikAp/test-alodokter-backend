# frozen_string_literal: true

class AppointmentsController < ApplicationController
  before_action :authorize_patient!, only: [:create]

  def index
    patient = Patient.find_by(user_id: current_user.id)
    raise PatientNotFoundError if patient.nil?

    appointments = Appointment.where(patient_id: patient.id)
                              .includes(:doctor)
                              .sort_by { |apt| [apt.date, apt.start_time] }

    data = appointments.map do |apt|
      {
        _id: apt.id.to_s,
        date: apt.date,
        start_time: apt.start_time,
        end_time: apt.end_time,
        doctor: {
          _id: apt.doctor.id.to_s,
          name: apt.doctor.user.name
        },
        created_at: apt.created_at,
        updated_at: apt.updated_at
      }
    end

    render_success(data: data, message: "Appointments retrieved successfully", status: :ok)
  end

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
    params.permit(:doctor_id, :date, :start_time, :end_time)
  end
end
