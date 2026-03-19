# frozen_string_literal: true

class DoctorsController < ApplicationController
  def show
    doctors = Doctor.includes(practice_days: :time_slots).all

    render_success(data: doctors, status: :ok)
  end
end
