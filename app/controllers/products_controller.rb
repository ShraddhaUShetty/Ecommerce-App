class ProductsController < ApplicationController
  before_action :check_admin, only: [:new, :create]

  def index
    @categories = Category.includes(:products)
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to root_path
    else
      render :new
    end
  end

  private

  def check_admin
    redirect_to root_path, alert: "Not allowed" unless current_user&.role == "admin"
  end

  def product_params
    params.require(:product).permit(:name, :description, :price, :category_id)
  end
end