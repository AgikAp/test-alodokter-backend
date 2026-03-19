class MedicalHistory
  include Mongoid::Document
  include Mongoid::Timestamps
  field :disease, type: String
  field :date, type: Date
  belongs_to :patient
end
