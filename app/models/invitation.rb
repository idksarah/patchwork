class Invitation < ApplicationRecord
  belongs_to :sender, class_name: "User"
  belongs_to :project
  validates :recipient_email, presence: true
  before_create :generate_token

  def generate_token
    self.token = SecureRandom.hex(10)
  end
end
