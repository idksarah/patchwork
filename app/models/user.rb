require "httparty"
class User < ApplicationRecord
  devise :database_authenticatable, :rememberable, :validatable,
       :omniauthable, omniauth_providers: [ :slack_openid ]

  def next_scrapbook
    self.class.where("id > ?", id).first || self.class.where("id = 1").first
  end

  def prev_scrapbook
    self.class.where("id < ?", id).last || self.class.last
  end

  def self.from_omniauth(auth, display_name)
    find_or_create_by(provider: auth.provider, uid: auth.uid) do |user|
      user.email = auth.info.email
      user.password = Devise.friendly_token[0, 20]
      user.display_name = display_name
      user.slack_id = auth.extra.data.user_id
      user.name = auth.info.name # assuming the user model has a name
      user.image = auth.info.image # assuming the user model has an image
      # If you are using confirmable and the provider(s) you use validate emails,
      # uncomment the line below to skip the confirmation emails.
      # user.skip_confirmation!
      user.save!
    end
  end
end
