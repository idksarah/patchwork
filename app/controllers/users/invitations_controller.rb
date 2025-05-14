class InvitationsController < ApplicationController
  def accept
    invitation = Invitation.find_by(token: params[:token])

    if invitation && !invitation.accepted
      user = current_user
      ProjectMembership.create!(user: user, project: invitation.project)
      invitation.update!(accepted: true)

      redirect_to project_path(invitation.project), notice: "you’ve joined the project!"
    else
      redirect_to root_path, alert: "invalid or expired invite"
    end
  end
end
