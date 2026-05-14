class ShopsController < ApplicationController
  allow_unauthenticated_access only: [ :show ]
  before_action :require_user, except: [ :show ]
  before_action :set_shop, only: [ :show, :edit, :update ]

  def show
    @products = @shop.products.recent.page(params[:page]).per(20)
  end

  def new
    @shop = Shop.new
  end

  def create
    @shop = current_user.shops.build(shop_params)

    if @shop.save
      redirect_to @shop, notice: "Shop created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize_owner!
  end

  def update
    authorize_owner!

    if @shop.update(shop_params)
      redirect_to @shop, notice: "Shop updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_shop
    @shop = Shop.friendly.find(params[:id])
  end

  def authorize_owner!
    redirect_to root_path, alert: "Not authorized" unless @shop.user == current_user
  end

  def shop_params
    params.require(:shop).permit(:name, :description, :address, :whatsapp, :instagram, :logo)
  end
end
