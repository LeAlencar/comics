class CreateShops < ActiveRecord::Migration[8.1]
  def change
    create_table :shops do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.string :address
      t.string :whatsapp
      t.string :instagram
      t.boolean :active, default: true
      t.timestamps
    end

    add_index :shops, [ :user_id, :slug ], unique: true
  end
end
