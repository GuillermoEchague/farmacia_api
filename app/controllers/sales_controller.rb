module Api
  module V1 
    class Api::SalesController < ApplicationController
      before_action :set_sale, only: [:show, :cancel]
    
      def index
        render json: Sale.includes(:detail_sales).all, include: :detail_sales
      end
    
      def show
        render json: @sale, include: :detail_sales
      end
    
      def create
        ActiveRecord::Base.transaction do
          sale = Sale.new(user: current_user, total: 0, estado: "PENDIENTE")
          total = 0
    
          params[:items].each do |item|
            product = Product.find(item[:product_id])
            batch = product.batches.where("cantidad >= ?", item[:cantidad]).order(:fecha_caducidad).first
            raise "Stock insuficiente para #{product.nombre}" unless batch
    
            sale.detail_sales.build(
              product: product,
              batch: batch,
              cantidad: item[:cantidad],
              precio_unitario: product.precio_venta
            )
    
            batch.update!(cantidad: batch.cantidad - item[:cantidad])
            total += product.precio_venta * item[:cantidad]
          end
    
          sale.total = total
          sale.save!
          render json: sale, include: :detail_sales, status: :created
        end
      rescue => e
        render json: { error: e.message }, status: :unprocessable_entity
      end
    
      def cancel
        @sale.update!(estado: "CANCELADO")
        render json: @sale
      end
    
      private
    
      def set_sale
        @sale = Sale.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Venta no encontrada" }, status: :not_found
      end
    end
    
  end
end