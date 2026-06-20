module Api
  class ProductsController < ApplicationController

    def index
      render json: Product.all.as_json(
        only: [:id, :name, :description, :price],
        include: { category: { only: [:name] } }
      )
    end

  end
end