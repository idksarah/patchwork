class Project < ApplicationRecord
  # include EmailValidatable
  belongs_to :creator, class_name: "User", foreign_key: "created_by_id"
  has_many :project_memberships
  has_many :users, through: :project_memberships
  has_many :contributions

  # devise :secure_validatable,email_validation: false

  # attr_accessor :invite_emails
  # validates :invite_emails, "valid_email_2/email": true, allow_blank: true
  validates :name, :description, presence: true
end
