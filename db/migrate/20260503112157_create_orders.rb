class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.float :total

      t.timestamps
    end
  end
end
