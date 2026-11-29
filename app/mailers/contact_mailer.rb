class ContactMailer < ApplicationMailer
  def new_message(message)
    @message = message
    mail(to: ENV.fetch("ADMIN_EMAIL", "admin@example.com"),
         reply_to: message.email,
         subject: I18n.t("mailers.contact.subject", subject: message.subject))
  end
end
