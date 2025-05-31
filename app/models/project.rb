class Project < ApplicationRecord
  # include EmailValidatable
  attr_accessor :invite_emails
  belongs_to :creator, class_name: "User", foreign_key: "created_by_id"
  has_many :project_memberships
  has_many :users, through: :project_memberships
  has_many :contributions
  belongs_to :patch

  validates :name, :description, presence: true

  validate :validate_invite_emails_format

  # devise :secure_validatable,email_validation: false

  # attr_accessor :invite_emails
  # validates :invite_emails, "valid_email_2/email": true, allow_blank: true
  #
  private

  def validate_invite_emails_format
    return if invite_emails.blank?

    invalid_emails = invite_emails.split(",").map(&:strip).reject do |email|
      URI::MailTo::EMAIL_REGEXP.match?(email)
    end

    if invalid_emails.any?
      errors.add(:invite_emails, "contains invalid emails: #{invalid_emails.join(', ')}")
    end
  end
end
