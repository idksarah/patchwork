class ProjectsController < ApplicationController
  before_action :set_project, only: [ :show, :send_invitation ]

  def show
    @patch = @project.patch
  end

  def send_invitation
    Rails.logger.debug "PARAMS: #{params.inspect}"
    recipient_email = params[:recipient_email]
    @project = Project.find(params[:id])

    invitation = Invitation.create!(
      sender: current_user,
      recipient_email: recipient_email,
      project: @project
    )

    InviteMailer.with(invitation: invitation).invite_email.deliver_now

    redirect_back(fallback_location: patches_path, notice: "invitation sent!")
  end


  private

  def set_project
    @project = Project.find(params[:id])
  end
end
