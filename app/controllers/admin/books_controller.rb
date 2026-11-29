module Admin
  class BooksController < BaseController
    before_action :set_book, only: %i[edit update destroy]

    def index
      @books = Book.includes(:author).order(:title).page(params[:page]).per(20)
    end

    def new
      @book = Book.new
    end

    def create
      @book = Book.new(book_params)
      if @book.save
        redirect_to admin_books_path, notice: t("flash.book_created")
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit; end

    def update
      if @book.update(book_params)
        redirect_to admin_books_path, notice: t("flash.book_updated")
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      if @book.destroy
        redirect_to admin_books_path, notice: t("flash.book_deleted")
      else
        redirect_to admin_books_path, alert: @book.errors.full_messages.to_sentence
      end
    end

    private

    def set_book = @book = Book.find(params[:id])

    def book_params
      params.require(:book).permit(:title, :author_id, :isbn, :price, :stock, :publisher,
                                   :year, :language, :pages, :description, :cover,
                                   category_ids: [])
    end
  end
end
