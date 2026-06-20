class CartsController < ApplicationController

  def show
    @cart = Cart.first
    @items = @cart&.cart_items&.includes(:product) || []
  end

end