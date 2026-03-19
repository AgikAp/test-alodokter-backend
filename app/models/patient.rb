class Patient
  include Mongoid::Document
  include Mongoid::Timestamps
  belongs_to :user
end
