class ProjectMailer < ApplicationMailer
  default from: "fakegmail@hackclub.com" # change this lmfao
  def invite_user(email, project)
    @project = project
    @invite_url = invites_accept_url(email: email, project_id: project.id)

    mail(to: email, subject: "You're invited to join #{project.creator.name}'s #{project.name}!")
  end
end
