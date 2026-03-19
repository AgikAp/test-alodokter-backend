# frozen_string_literal: true

class DoctorsController < ApplicationController
  skip_before_action :authorize_request, only: [:show]

  def show
    doctors = Doctor.includes(:user).all
    
    data = doctors.map do |doctor|
      {
        _id: doctor.id.to_s,
        name: doctor.user.name,
        email: doctor.user.email,
        created_at: doctor.created_at,
        updated_at: doctor.updated_at
      }
    end

    render_success(data: data, status: :ok)
  end
end
