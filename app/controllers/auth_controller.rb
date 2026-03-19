class AuthController < ApplicationController
  skip_before_action :authorize_request, only: [ :login, :register_patient ]

  def login
    user = User.where(email: params[:email]).first

    if user&.authenticate(params[:password])
      token = JwtService.encode(user_id: user.id.to_s)

      render json: {
        token: token,
        user: {
          id: user.id.to_s,
          email: user.email,
          role: user.role
        }
      }
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  def register_patient
    user = User.create!(user_params.merge(role: "patient"))
    patient = Patient.create!(user: user)
    token = JwtService.encode({ user_id: user.id.to_s, role: user.role.to_s })

    render_success(
      data: {
        token: token,
        user: {
          id: user.id.to_s,
          email: user.email,
          role: user.role
        },
        patient: {
          id: patient.id.to_s
        }
      },
      status: :created
    )
  end

  private

  def user_params
    params.permit(:name, :email, :password, :password_confirmation)
  end
end
