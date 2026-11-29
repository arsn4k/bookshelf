class OrderMailer < ApplicationMailer
  def confirmation(order)
    @order = order
    mail(to: order.user.email, subject: I18n.t("mailers.order.subject", id: order.id))
  end
end
