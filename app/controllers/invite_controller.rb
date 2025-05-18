class InviteController < ApplicationController
  def accept
    @project = Project.find(params[:project_id])
    @invitee_email = params[:email]
  end
end
