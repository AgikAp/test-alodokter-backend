User.destroy_all
Doctor.destroy_all
PracticeDay.destroy_all

now = Time.now()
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

[ "Monday", "Tuesday", "Wednesday", "Thursday", "Friday" ].each do |day|
  PracticeDay.create!(
    doctor: doctor1,
    day: day,
    start_time: Time.local(now.year, now.month, now.day, 8, 0, 0),
    end_time: Time.local(now.year, now.month, now.day, 11, 0, 0),
  )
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

[ "Monday", "Tuesday", "Wednesday", "Thursday", "Friday" ].each do |day|
  PracticeDay.create!(
    doctor: doctor2,
    day: day,
    start_time: Time.local(now.year, now.month, now.day, 8, 0, 0),
    end_time: Time.local(now.year, now.month, now.day, 11, 0, 0),
    )
end

puts "Doctor seeded!"
