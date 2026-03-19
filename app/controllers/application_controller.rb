class ApplicationController < ActionController::API
  require 'active_record'
  require 'mongoid'
  before_action :authorize_request

  rescue_from ::ActiveRecord::RecordInvalid, with: :validation_error
  rescue_from Mongoid::Errors::Validations, with: :validation_error
  rescue_from Mongoid::Errors::MongoidError, with: :validation_error

  rescue_from ::ActiveRecord::RecordNotFound, with: :not_found
  rescue_from ActionController::ParameterMissing, with: :bad_request
  rescue_from JWT::DecodeError, with: :unauthorized_request
  
  rescue_from PatientNotFoundError, with: :patient_not_found
  rescue_from AppointmentCreationError, with: :appointment_creation_error
  rescue_from UnauthorizedError, with: :unauthorized_request
  
  rescue_from StandardError, with: :internal_error

  attr_reader :current_user

  def render_success(data: nil, message: "Success", status: :ok)
    render json: {
      success: true,
      message: message,
      data: data,
      errors: nil
    }, status: status
  end

  def render_error(message: "Error", errors: nil, status: :unprocessable_entity)
    render json: {
      success: false,
      message: message,
      data: nil,
      errors: errors
    }, status: status
  end

  def authorize_patient!
    unless current_user&.role == "patient"
      render_error(
        message: "Forbidden",
        errors: "Only patient can access this resource",
        status: :forbidden
      )
    end
  end

  private

  def authorize_request
    header = request.headers["Authorization"]
    token = header&.split(" ")&.last if header

    decoded = JwtService.decode(token)

    if decoded
      @current_user = User.find(decoded[:user_id])
    else
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end

  def validation_error(e)
    errors =
      if e.is_a?(Mongoid::Errors::Validations) && e.document
        e.document.errors.full_messages
      elsif e.respond_to?(:record) && e.record
        e.record.errors.full_messages
      else
        [e.message]
      end

    render_error(
      message: "Validation failed",
      errors: errors,
      status: :unprocessable_entity
    )
  end

  def not_found(e)
    render_error(message: "Data not found", errors: e.message, status: :not_found)
  end

  def bad_request(e)
    render_error(message: "Bad request", errors: e.message, status: :bad_request)
  end

  def unauthorized_request(e)
    render_error(message: "Unauthorized", errors: e.message, status: :unauthorized)
  end

  def patient_not_found(e)
    render_error(message: "Patient profile not found", status: :not_found)
  end

  def appointment_creation_error(e)
    errors = e.errors.is_a?(Array) ? e.errors : [e.errors]
    render_error(
      message: "Failed to create appointment",
      errors: errors,
      status: :unprocessable_entity
    )
  end

  def internal_error(e)
    Rails.logger.error(e.full_message)

    if e.is_a?(Mongoid::Errors::Validations)
      return validation_error(e)
    end

    render_error(
      message: "Internal server error",
      errors: Rails.env.development? ? e.message : nil,
      status: :internal_server_error
    )
  end
end
