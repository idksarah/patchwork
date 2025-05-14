class InviteMailer < ApplicationMailer
  default from: "sarah.p.ngai@gmail.com" # change this email !!!!!!!!!!!!!!!!!!!!!!!!

  def invite_email
    @invitation = params[:invitation]
    @project = @invitation.project
    @recipient_email = @invitation.recipient_email

    mail(to: @recipient_email, subject: "You are invited to join a project!")
  end
end
