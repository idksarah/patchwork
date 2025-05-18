class InvitesController < ApplicationController
  def accept
    @project = Project.find(params[:project_id])
    @invite_email = params[:email]

    @oauth_state = {
      project_id: @project.id,
      email: @invite_email
    }.to_query
  end
end
