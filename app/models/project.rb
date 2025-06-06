class Project < ApplicationRecord
  # include EmailValidatable
  attr_accessor :invite_emails
  belongs_to :creator, class_name: "User", foreign_key: "created_by_id"
  has_many :project_memberships, dependent: :delete_all
  has_many :users, through: :project_memberships
  has_many :contributions, dependent: :delete_all
  belongs_to :patch

  validates :name, :description, presence: true

  validate :validate_invite_emails_format

  after_create :enqueue_airtable_sync

  # devise :secure_validatable,email_validation: false

  # attr_accessor :invite_emails
  # validates :invite_emails, "valid_email_2/email": true, allow_blank: true
  #
  #
  #
  def sync_with_airtable!
    logger.debug("checkpoint!")
    uri = URI("https://api.airtable.com/v0/appCKTmSDyd30EtDf/projects")
    request = Net::HTTP::Patch.new(uri)
    request["Authorization"] = "Bearer #{ENV.fetch('AIRTABLE_API_KEY')}"
    request["Content-Type"] = "application/json; charset=UTF-8"
    request.body = {
      performUpsert: {
        fieldsToMergeOn: [ "id" ]
      },
      records: [
        {
          fields: {
            id: id,
            name: name,
            description: description,
            created_by: created_by,
            created_by_id: created_by_id,
            join_code: join_code,
            user_id: user_id,
            patch_id: patch_id,
            image_url: image_url,
            demo_url: demo_url
          }
        }
      ]
    }.to_json

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(request)
    end

    puts response.body
    logger.debug(response.body)

    self.airtable_record_id = JSON.parse(response.body).dig("records", 0, "id")
    save!
  end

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

  def enqueue_airtable_sync
    SyncProjectWithAirtableJob.perform_later(id)
  end
end
