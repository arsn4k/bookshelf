class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :status,          null: false, default: 0
      t.integer :delivery_method, null: false, default: 0
      t.integer :payment_method,  null: false, default: 0
      t.decimal :delivery_cost,   precision: 8, scale: 2, null: false, default: 0
      t.string  :phone,   null: false
      t.string  :address
      t.string  :branch
      t.timestamps
    end
  end
end
