class WishlistsController < ApplicationController
  before_action :require_user
  def create
    @product = Product.find(params[:product_id]) if params[:product_id]
    @shop = Shop.friendly.find(params[:shop_id]) if params[:shop_id]

    wishlist = current_user.wishlists.build(product: @product, shop: @shop)

    if wishlist.save
      redirect_to request.referrer || root_path, notice: "Added to wishlist!"
    else
      redirect_to request.referrer || root_path, alert: "Already in wishlist"
    end
  end

  def destroy
    wishlist = current_user.wishlists.find(params[:id])
    wishlist.destroy
    redirect_to request.referrer || root_path, notice: "Removed from wishlist"
  end
end
