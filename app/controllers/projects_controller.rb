class ProjectsController < ApplicationController
  def create
    @project = Project.new(project_params)
    @project.creator = current_user
    @project.join_code = ("a".."z").to_a.shuffle[0, 6].join
    @project.invite_emails = params[:project][:invite_emails]

    if @project.save
      ProjectMembership.create(user: current_user, project: @project)
      Contribution.create!(user_id: current_user.id, project_id: @project.id, content: "")
      invite_emails = @project.invite_emails.to_s.split(",").map(&:strip).uniq
      invite_emails.each do |email|
        ProjectMailer.invite_user(email, @project).deliver_now # i think need to be deliver_later during prod
      end
      redirect_back fallback_location: root_path, notice: "project created and invites sent!"
    else
      Rails.logger.debug "Project save failed: #{@project.errors.full_messages.join(', ')}"
      flash[:alert] = @project.errors.full_messages.to_sentence
    end
  end
  def show
    @project = Project.find(params[:id])
  end

  def index
    @projects = Project.all
  end

  def join
    join_code = params[:join_code]
    project = Project.find_by(join_code: join_code)
    if project
      ProjectMembership.create(user: current_user, project: project)
      redirect_back fallback_location: root_path, notice: "joined project!"
    else
      redirect_to root_path, alert: "invalid join code. try again?"
    end
  end

  def update
    @project = Project.find(params[:id])
    if @project.update(project_params)
      redirect_back fallback_location: root_path, notice: "project updated!"
    else
      render :edit, status: unprocessable_entity
    end
  end

  private
  def project_params
    params.require(:project).permit(:name, :description, :patch_id, :invite_emails, :image_url, :demo_url)
  end
end
