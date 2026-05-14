class DiscoveryController < ApplicationController
  allow_unauthenticated_access

  def index
    @new_arrivals = Product.includes(:shop).recent.available.limit(12)
    @shops = Shop.includes(:products).active.limit(8)
  end
end
