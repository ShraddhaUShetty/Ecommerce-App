class OrdersController < ApplicationController

  def payment
    @cart = Cart.first
    @items = @cart.cart_items.includes(:product)
  end

  def confirm_payment
    cart = Cart.first

    total = cart.cart_items.sum do |item|
      item.product.price * item.quantity
    end

    Order.create(total: total)

    cart.cart_items.destroy_all

    redirect_to root_path, notice: "Payment successful & Order placed ✅"
  end

end