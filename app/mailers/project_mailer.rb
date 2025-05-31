class ProjectMailer < ApplicationMailer
  default from: "fakegmail@hackclub.com" # change this lmfao
  def invite_user(email, project)
    @project = project
    @home_url = root_url
    mail(to: email, subject: "patchwork: join #{project.name}!")
    puts mail.body.encoded
  end
end
