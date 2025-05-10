class Users::OmniauthCallbacksController < Devise::OmniauthCallbacksController
  # See https://github.com/omniauth/omniauth/wiki/FAQ#rails-session-is-clobbered-after-callback-on-developer-strategy
  skip_before_action :verify_authenticity_token

<<<<<<< Updated upstream
  def slack_openid
    # You need to implement the method below in your model (e.g. app/models/user.rb)
    @access_token = request.env["omniauth.auth"].credentials.token
    @user = User.from_omniauth(request.env["omniauth.auth"])
=======
    def slack_openid
    auth = request.env["omniauth.auth"]
    uid = auth.uid
  response = HTTParty.get("https://slack.com/api/users.profile.get", headers: { Authorization: "Bearer " + auth.credentials.token, 'Content-Type': "application/json" })
    display_name = response.dig("profile", "display_name") || auth.info.name || auth.info.email

    @user = User.from_omniauth(auth, display_name)
>>>>>>> Stashed changes
    if @user.persisted?
      sign_in_and_redirect @user, event: :authentication # this will throw if @user is not activated
      set_flash_message(:notice, :success, kind: "slack_openid") if is_navigational_format?
    else
      session["devise.slack_openid_data"] = {
        provider: request.env["omniauth.auth"].provider,
        uid: request.env["omniauth.auth"].uid,
        email: request.env["omniauth.auth"].info.email
      }
      redirect_to root_path
    end
    end

    def failure
      logger.info(params[:error_description])
      reason = params[:error_description]
      redirect_to root_path
      set_flash_message(:notice, :failure, kind: "slack", reason: reason) if is_navigational_format?
    end
end
