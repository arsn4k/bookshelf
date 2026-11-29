module Admin
  class CategoriesController < BaseController
    def index
      @categories = Category.order(:name)
      @category   = Category.new
    end

    def create
      @category = Category.new(params.require(:category).permit(:name))
      if @category.save
        redirect_to admin_categories_path, notice: t("flash.category_created")
      else
        redirect_to admin_categories_path, alert: @category.errors.full_messages.to_sentence
      end
    end

    def destroy
      Category.find(params[:id]).destroy
      redirect_to admin_categories_path, notice: t("flash.category_deleted")
    end
  end
end
