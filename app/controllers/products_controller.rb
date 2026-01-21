module Api
  module V1
    class Api::ProductsController < ApplicationController
      before_action :authorize_admin, only: [:create, :update, :destroy]
      before_action :set_product, only: [:show, :update, :destroy]
    
      def index
        render json: Product.all
      end
    
      def show
        render json: @product
      end
    
      def create
        product = Product.new(product_params)
        if product.save
          render json: product, status: :created
        else
          render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
        end
      end
    
      def update
        if @product.update(product_params)
          render json: @product
        else
          render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
        end
      end
    
      def destroy
        @product.destroy
        head :no_content
      end
    
      private
    
      def set_product
        @product = Product.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Producto no encontrado" }, status: :not_found
      end
    
      def product_params
        params.require(:product).permit(:nombre, :tipo, :categoria, :precio_compra, :precio_venta, :stock_min, :stock_max, :clasificacion_abc, :supplier_id)
      end
    end
  end
end



