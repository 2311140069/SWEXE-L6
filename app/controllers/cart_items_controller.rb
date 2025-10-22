class CartItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    cart = current_cart
    cart_item = cart.cart_items.find_by(product_id: product.id)

    if cart_item
      cart_item.quantity += 1
      cart_item.save
    else
      cart.cart_items.create(product: product, quantity: 1)
    end

    redirect_to cart_path(cart), notice: "#{product.name}をカートに追加しました。"
  end

  def destroy
    cart = current_cart
    cart_item = cart.cart_items.find(params[:id])
    cart_item.destroy
    redirect_to cart_path(cart), notice: "カートから削除しました。"
  end
end
