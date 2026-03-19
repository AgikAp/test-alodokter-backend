class PracticeDay
  include Mongoid::Document
  include Mongoid::Timestamps
  field :day, type: String
  belongs_to :doctor
end
