class ApplicationController < ActionController::API
  before_action :authorize_request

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


  # === SUCCESS & ERROR RESPONSE ===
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

  rescue_from ActiveRecord::RecordNotFound do |e|
    render_error(
      message: "Data not found",
      errors: e.message,
      status: :not_found
    )
  end

  rescue_from ActiveRecord::RecordInvalid do |e|
    render_error(
      message: "Validation failed",
      errors: e.record.errors.full_messages,
      status: :unprocessable_entity
    )
  end

  rescue_from ActionController::ParameterMissing do |e|
    render_error(
      message: "Bad request",
      errors: e.message,
      status: :bad_request
    )
  end

  rescue_from JWT::DecodeError do |e|
    render_error(
      message: "Invalid token",
      errors: e.message,
      status: :unauthorized
    )
  end

  rescue_from StandardError do |e|
    render_error(
      message: "Internal server error",
      errors: Rails.env.development? ? e.message : nil,
      status: :internal_server_error
    )
  end

  private

  def authorize_request
    header = request.headers["Authorization"]
    token = header.split(" ").last if header

    decoded = JwtService.decode(token)

    if decoded
      @current_user = User.find(decoded[:user_id])
    else
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end
end
