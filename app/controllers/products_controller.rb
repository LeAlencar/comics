class ProductsController < ApplicationController
  allow_unauthenticated_access only: [ :index, :show, :search ]
  before_action :require_user, except: [ :index, :show ]
  before_action :set_shop, except: [ :index, :show ]
  before_action :set_product, only: [ :edit, :update, :destroy ]

  def index
    @products = Product.includes(:shop).recent.page(params[:page]).per(20)
  end

  def show
    @product = Product.friendly.find(params[:id])
    @shop = @product.shop
  end

  def search
    @query = params[:q]
    @products = Product.includes(:shop)
      .where("title LIKE ? OR publisher LIKE ?", "%#{@query}%", "%#{@query}%")
      .page(params[:page])
      .per(20)

    render :search
  end

  def new
    @product = @shop.products.build
  end

  def create
    @product = @shop.products.build(product_params)

    if @product.save
      redirect_to [ @shop, @product ], notice: "Product created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize_owner!
  end

  def update
    authorize_owner!

    if @product.update(product_params)
      redirect_to [ @shop, @product ], notice: "Updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize_owner!
    @product.destroy
    redirect_to @shop, notice: "Deleted!"
  end

  private

  def set_shop
    @shop = Shop.friendly.find(params[:shop_id])
  end

  def set_product
    @product = @shop.products.friendly.find(params[:id])
  end

  def authorize_owner!
    redirect_to root_path, alert: "Not authorized" unless @shop.user == current_user
  end

  # Note: this manual authorize_owner! approach is fine for an MVP.
  # For a larger app, look into the Pundit gem (gem "pundit"), which lets you
  # define authorization rules in dedicated Policy classes:
  #
  #   class ShopPolicy < ApplicationPolicy
  #     def update? = record.user == user
  #   end
  #
  # Then in the controller: authorize @shop
  # Pundit raises Pundit::NotAuthorizedError when the check fails.

  def product_params
    params.require(:product).permit(:title, :description, :price, :status, :quantity,
                                    :publisher, :category, :release_year, :cover_image, tag_list: [])
  end
end
