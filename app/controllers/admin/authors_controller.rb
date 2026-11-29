module Admin
  class AuthorsController < BaseController
    def index
      @authors = Author.order(:name)
      @author  = Author.new
    end

    def create
      @author = Author.new(params.require(:author).permit(:name, :bio))
      if @author.save
        redirect_to admin_authors_path, notice: t("flash.author_created")
      else
        redirect_to admin_authors_path, alert: @author.errors.full_messages.to_sentence
      end
    end

    def destroy
      author = Author.find(params[:id])
      if author.destroy
        redirect_to admin_authors_path, notice: t("flash.author_deleted")
      else
        redirect_to admin_authors_path, alert: author.errors.full_messages.to_sentence
      end
    end
  end
end
