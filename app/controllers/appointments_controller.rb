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

    # Check for idempotent re-submission
    idempotency_key = request.headers['Idempotency-Key']
    if idempotency_key.present?
      existing = Appointment.find_by(idempotency_key: idempotency_key)
      if existing.present?
        return render_success(
          data: appointment_response(existing),
          message: "Appointment already exists",
          status: :ok
        )
      end
    end

    appointment = Appointment.new(appointment_params)
    appointment.patient_id = patient.id
    appointment.idempotency_key = idempotency_key if idempotency_key.present?

    unless appointment.valid?
      error_message = if appointment.errors.full_messages.any? { |msg| msg.include?("Doctor has an appointment") }
                        "Doctor is not available at the requested time"
                      else
                        appointment.errors.full_messages.join(", ")
                      end
      return render_error(
        message: "Failed to create appointment",
        errors: [error_message],
        status: :unprocessable_entity
      )
    end

    unless appointment.save
      error_message = if appointment.errors.full_messages.any? { |msg| msg.include?("Doctor has an appointment") }
                        "Doctor is not available at the requested time"
                      else
                        appointment.errors.full_messages.join(", ")
                      end
      return render_error(
        message: "Failed to create appointment",
        errors: [error_message],
        status: :unprocessable_entity
      )
    end

    render_success(
      data: appointment_response(appointment),
      message: "Appointment created successfully",
      status: :created
    )
  end

  private

  def appointment_params
    params.permit(:doctor_id, :date, :start_time, :end_time)
  end

  def appointment_response(appointment)
    {
      _id: appointment.id.to_s,
      date: appointment.date,
      start_time: appointment.start_time,
      end_time: appointment.end_time,
      doctor_id: appointment.doctor_id.to_s,
      patient_id: appointment.patient_id.to_s,
      created_at: appointment.created_at,
      updated_at: appointment.updated_at
    }
  end
end
