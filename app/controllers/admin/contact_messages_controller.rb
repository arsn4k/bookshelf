module Admin
  class ContactMessagesController < BaseController
    def index
      @messages = ContactMessage.order(created_at: :desc)
    end

    def update
      ContactMessage.find(params[:id]).update(processed: true)
      redirect_to admin_contact_messages_path, notice: t("flash.message_processed")
    end
  end
end
