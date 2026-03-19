User.destroy_all
Doctor.destroy_all

user1 = User.create!(
  name: "Dr Budi",
  email: "drbudi@mail.com",
  role: "doctor",
  password: "123456",
  password_confirmation: "123456"
)

Doctor.create!(user: user1)

user2 = User.create!(
  name: "Dr Rama",
  email: "drrama@mail.com",
  role: "doctor",
  password: "123456",
  password_confirmation: "123456"
)

Doctor.create!(user: user2)

# Create test patients
patient_user1 = User.create!(
  name: "Budi Santoso",
  email: "budi@patient.com",
  role: "patient",
  password: "123456",
  password_confirmation: "123456"
)

Patient.create!(user: patient_user1)

patient_user2 = User.create!(
  name: "Siti Nurhaliza",
  email: "siti@patient.com",
  role: "patient",
  password: "123456",
  password_confirmation: "123456"
)

Patient.create!(user: patient_user2)

puts "Doctors and Patients seeded!"
