module Api
  module V1
    class InventoriesController < ApplicationController

      # GET /api/v1/inventories
      def index
        inventories = Inventory.includes(:product).all

        render json: inventories, status: :ok
      end

      # POST /api/v1/inventories
      def create
        inventory = Inventory.new(inventory_params)

        if inventory.save
          render json: inventory, status: :created
        else
          render json: { errors: inventory.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def inventory_params
        params.require(:inventory).permit(
          :product_id,
          :quantity,
          :minimum_stock
        )
      end
    end
  end
end