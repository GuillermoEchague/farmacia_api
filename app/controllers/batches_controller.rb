module Api
  module V1
    class Api::BatchesController < ApplicationController
      before_action :authorize_admin, only: [:create, :update, :destroy]
      before_action :set_batch, only: [:show, :update, :destroy]
    
      def index
        if params[:product_id]
          render json: Product.find(params[:product_id]).batches
        else
          render json: Batch.all
        end
      end
    
      def show
        render json: @batch
      end
    
      def create
        batch = Batch.new(batch_params)
        if batch.save
          render json: batch, status: :created
        else
          render json: { errors: batch.errors.full_messages }, status: :unprocessable_entity
        end
      end
    
      def update
        if @batch.update(batch_params)
          render json: @batch
        else
          render json: { errors: @batch.errors.full_messages }, status: :unprocessable_entity
        end
      end
    
      def destroy
        @batch.destroy
        head :no_content
      end
    
      private
    
      def set_batch
        @batch = Batch.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Lote no encontrado" }, status: :not_found
      end
    
      def batch_params
        params.require(:batch).permit(:product_id, :lote, :fecha_caducidad, :cantidad)
      end
    end
    
  
  end
end