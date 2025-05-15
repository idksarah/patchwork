require "httparty"
class User < ApplicationRecord
  devise :database_authenticatable, :rememberable, :validatable,
       :omniauthable, omniauth_providers: [ :slack_openid ]

  has_many :sent_invitations, class_name: "Invitation", foreign_key: "sender_id"
  has_many :project_contributions
  has_many :projects, through: :project_contributions

  def self.from_omniauth(auth, display_name)
    find_or_create_by(provider: auth.provider, uid: auth.uid) do |user|
      user.role = "user"
      user.email = auth.info.email
      user.password = Devise.friendly_token[0, 20]
      user.display_name = display_name
      user.slack_id = auth.extra.data.user_id
      user.name = auth.info.name # assuming the user model has a name
      user.image = auth.info.image # assuming the user model has an image
      # user.skip_confirmation!
      user.save!
    end
  end
end
