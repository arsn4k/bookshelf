class CreateBooks < ActiveRecord::Migration[7.1]
  def change
    create_table :books do |t|
      t.string     :title, null: false
      t.references :author, null: false, foreign_key: true
      t.string     :isbn,  null: false
      t.decimal    :price, precision: 8, scale: 2, null: false
      t.integer    :stock, null: false, default: 0
      t.string     :publisher
      t.integer    :year
      t.string     :language, default: "uk"
      t.integer    :pages
      t.text       :description
      t.timestamps
    end
    add_index :books, :isbn, unique: true
    add_index :books, :title
  end
end
