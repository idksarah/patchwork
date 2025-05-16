class ProjectsController < ApplicationController
  def create
    @project = Project.new(project_params)
    @project.creator = current_user
    if @project.save
      ProjectMembership.create(user: current_user, project: @project)

      invite_emails = params[:invite_emails].to_s.split(",").map(&:strip).uniq
      invite_emails.each do |email|
        ProjectMailer.invite_user(email, @project).deliver_now # i think need to be deliver_later during prod
      end
      redirect_to @project, notice: "project created and invites sent!"
    end
  end
  def show
    @project = Project.find(params[:id])
  end

  def index
    @projects = Project.all
  end

  private
  def project_params
    params.require(:project).permit(:name, :description)
  end
end
