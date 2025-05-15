class InvitationsController < ApplicationController
  def accept
    invitation = Invitation.find_by(token: params[:token])

    if invitation.nil? || invitation.accepted
      redirect_to root_path, alert: "Invalid or expired invite"
      return
    end

    if current_user.nil?
      session[:pending_invite_token] = params[:token]
      render :redirect_to_slack
      return
    end

    ProjectMembership.create!(user: current_user, project: invitation.project)
    invitation.update!(accepted: true)

    redirect_to project_path(invitation.project), notice: "You’ve joined the project!"
  end
end
