class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.references :shop, null: false, foreign_key: true
      t.string :title, null: false
      t.string :slug
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :status, default: 0  # 0: available, 1: pre_order, 2: sold_out
      t.integer :quantity, default: 1
      t.string :publisher
      t.string :category
      t.integer :release_year  # Optional
      t.timestamps
    end

    add_index :products, [ :shop_id, :slug ], unique: true
    add_index :products, [ :shop_id, :status ]
    add_index :products, :created_at, order: { created_at: :desc }
  end
end
