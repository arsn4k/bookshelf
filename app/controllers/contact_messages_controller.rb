class ContactMessagesController < ApplicationController
  def new
    @message = ContactMessage.new
    @message.name  = current_user.name  if user_signed_in?
    @message.email = current_user.email if user_signed_in?
  end

  def create
    @message = ContactMessage.new(params.require(:contact_message).permit(:name, :email, :subject, :body))
    if @message.save
      ContactMailer.new_message(@message).deliver_later
      redirect_to root_path, notice: t("flash.contact_sent")
    else
      render :new, status: :unprocessable_entity
    end
  end
end
