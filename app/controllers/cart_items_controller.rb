class CartItemsController < ApplicationController

  def create
    cart = Cart.first || Cart.create

    product = Product.find(params[:product_id])
    item = cart.cart_items.find_by(product_id: product.id)

    if item
      item.quantity += 1
      item.save
    else
      cart.cart_items.create(product: product, quantity: 1)
    end

    redirect_to root_path, notice: "Item added to cart ✅"
  end

  def destroy
    item = CartItem.find(params[:id])

    if item.quantity > 1
      item.update(quantity: item.quantity - 1)
    else
      item.destroy
    end

    redirect_to cart_path, notice: "Item removed ❌"
  end

end