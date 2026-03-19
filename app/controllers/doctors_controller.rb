# frozen_string_literal: true

class DoctorsController < ApplicationController
  def show
    doctors = Doctor.includes(practice_days: :time_slots).all
    
    data = doctors.map do |doctor|
      {
        _id: doctor.id.to_s,
        created_at: doctor.created_at,
        updated_at: doctor.updated_at,
        user_id: doctor.user_id.to_s,
        practice_days: doctor.practice_days.map do |practice_day|
          {
            _id: practice_day.id.to_s,
            day: practice_day.day,
            doctor_id: practice_day.doctor_id.to_s,
            created_at: practice_day.created_at,
            updated_at: practice_day.updated_at,
            time_slots: practice_day.time_slots.map do |time_slot|
              {
                _id: time_slot.id.to_s,
                time: time_slot.time,
                practice_day_id: time_slot.practice_day_id.to_s,
                created_at: time_slot.created_at,
                updated_at: time_slot.updated_at
              }
            end
          }
        end
      }
    end

    render_success(data: data, status: :ok)
  end
end
