class ProjectsController < ApplicationController
  before_action :set_project, only: [ :show, :send_invitation ]

  def create
    @project = Project.new(project_params)
    @project.project_id = generate_unique_project_id
    @project.collaborators = [ current_user.id ]

    if @project.save
      redirect_to @project, notice: "project created!"
    else
      render :new
    end
  end

  def generate_unique_project_id
    loop do
      id = rand(100000..999999)
      break id unless Project.exists?(project_id: id)
    end
  end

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
