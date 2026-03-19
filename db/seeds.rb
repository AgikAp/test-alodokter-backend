User.destroy_all
Doctor.destroy_all
PracticeDay.destroy_all

now = Time.now()
times = [
  "09:30",
  "10:00",
  "11:00",
  "11:30",
  "13:00",
  "13:30",
  "14:00",
  "14:30"
]

user1 = User.create!(
  name: "Dr Budi",
  email: "drbudi@mail.com",
  role: "doctor",
  password: "123456",
  password_confirmation: "123456"
)

doctor1 = Doctor.create!(
  user: user1
)


["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"].each do |day|
  practice_day = PracticeDay.create!(
    doctor: doctor1,
    day: day
  )

  times.each do |time|
    practice_day.time_slots.create!(
      time: time
    )
  end
end

user2 = User.create!(
  name: "Dr Rama",
  email: "drrama@mail.com",
  role: "doctor",
  password: "123456",
  password_confirmation: "123456"
)

doctor2 = Doctor.create!(
  user: user2
)


["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"].each do |day|
  practice_day = PracticeDay.create!(
    doctor: doctor2,
    day: day
  )

  times.each do |time|
    practice_day.time_slots.create!(
      time: time
    )
  end
end

# Create test patients
patient_user1 = User.create!(
  name: "Budi Santoso",
  email: "budi@patient.com",
  role: "patient",
  password: "123456",
  password_confirmation: "123456"
)

patient1 = Patient.create!(user: patient_user1)

patient_user2 = User.create!(
  name: "Siti Nurhaliza",
  email: "siti@patient.com",
  role: "patient",
  password: "123456",
  password_confirmation: "123456"
)

patient2 = Patient.create!(user: patient_user2)

puts "Doctor and Patient seeded!"
