class WishlistsController < ApplicationController
  before_action :require_user

  def create
    @product = Product.find(params[:product_id]) if params[:product_id]
    @shop = Shop.friendly.find(params[:shop_id])

    wishlist = current_user.wishlists.build(product: @product, shop: @shop)

    respond_to do |format|
      if wishlist.save
        format.turbo_stream { render turbo_stream: turbo_stream.replace("wishlist_btn_#{@product.id}", partial: "wishlists/button", locals: { product: @product, saved: true }) }
        format.html { redirect_to request.referrer || root_path, notice: "Added to wishlist!" }
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("wishlist_btn_#{@product.id}", partial: "wishlists/button", locals: { product: @product, saved: true }) }
        format.html { redirect_to request.referrer || root_path }
      end
    end
  end

  def destroy
    wishlist = current_user.wishlists.find(params[:id])
    wishlist.destroy
    redirect_to request.referrer || root_path, notice: "Removed from wishlist"
  end
end
