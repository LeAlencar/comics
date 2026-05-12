class Wishlist < ApplicationRecord
  belongs_to :user
  belongs_to :product, optional: true
    belongs_to :shop
    validates :user_id, uniqueness: { scope: [ :product_id, :shop_id ] }
end
