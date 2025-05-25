require "httparty"
class Users::OmniauthCallbacksController < Devise::OmniauthCallbacksController
  # See https://github.com/omniauth/omniauth/wiki/FAQ#rails-session-is-clobbered-after-callback-on-developer-strategy
  skip_before_action :verify_authenticity_token
  before_action do
    Rails.logger.info "🌐 OmniAuth request.env['omniauth.params']: #{request.env['omniauth.params'].inspect}"
    Rails.logger.info "🌐 OmniAuth request.env['omniauth.auth']: #{request.env['omniauth.auth'].to_hash.inspect rescue 'No auth data'}"
    Rails.logger.info "🌐 OmniAuth request.env['rack.request.query_hash']: #{request.env['rack.request.query_hash'].inspect}"
  end


  def slack_openid
    # You need to implement the method below in your model (e.g. app/models/user.rb)
    @access_token = request.env["omniauth.auth"].credentials.token
    response = HTTParty.get("https://slack.com/api/users.profile.get?user=" + request.env["omniauth.auth"].uid.split("-")[1], headers: { Authorization: "Bearer " + ENV["BOT_USER_OAUTH_TOKEN"], 'Content-Type': "application/json" })
    @display_name = response.dig("profile", "display_name").presence || response.dig("profile", "real_name")
    @user = User.from_omniauth(request.env["omniauth.auth"], @display_name)

    if @user.persisted?
      sign_in @user, event: :authentication

      Rails.logger.info "#{request.env["omniauth.params"]["state"].inspect}"
      state = Rack::Utils.parse_nested_query(request.env["omniauth.params"]["state"])
      Rails.logger.info "Parsed state: #{state.inspect}"
      project_id = state["project_id"]
      Rails.logger.info "Project ID from state: #{project_id.inspect}"
      project = Project.find_by(id: project_id)
      Rails.logger.info "Project found: #{project.inspect}"
      if request.env["omniauth.params"]["state"]
          state = Rack::Utils.parse_nested_query(request.env [ "omniauth.params" ]["state"])
          project_id = state["project_id"]
          project = Project.find_by(id: project_id)
          if project
            ProjectMembership.find_or_create_by(user: current_user, project: project) if project
            redirect_to project_path(project), notice: "successfully joined #{project.name}!"
            return
          end
      end

    redirect_to root_path, notice: "Successfully authenticated with Slack."
    else
      session["devise.slack_openid_data"] = {
        provider: request.env["omniauth.auth"].provider,
        display_name: @display_name,
        uid: request.env["omniauth.auth"].uid,
        email: request.env["omniauth.auth"].info.email
      }
      redirect_to root_path # fix this path later
    end
  end

  def failure
    logger.info(params[:error_description])
    reason = params[:error_description]
    redirect_to root_path
    set_flash_message(:notice, :failure, kind: "slack", reason: reason) if is_navigational_format?
  end
end
