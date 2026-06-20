class AddQuantityToCartItems < ActiveRecord::Migration[8.1]
  def change
    unless column_exists?(:cart_items, :quantity)
      add_column :cart_items, :quantity, :integer, default: 1
    end
  end
end