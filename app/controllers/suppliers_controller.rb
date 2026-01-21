module Api
  module V1
    class Api::SuppliersController < ApplicationController
      before_action :set_supplier, only: [:show, :update, :destroy]
    
      def index
        render json: Supplier.all
      end
    
      def show
        render json: @supplier
      end
    
      def create
        supplier = Supplier.new(supplier_params)
        if supplier.save
          render json: supplier, status: :created
        else
          render json: { errors: supplier.errors.full_messages }, status: :unprocessable_entity
        end
      end
    
      def update
        if @supplier.update(supplier_params)
          render json: @supplier
        else
          render json: { errors: @supplier.errors.full_messages }, status: :unprocessable_entity
        end
      end
    
      def destroy
        @supplier.destroy
        head :no_content
      end
    
      private
    
      def set_supplier
        @supplier = Supplier.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Proveedor no encontrado" }, status: :not_found
      end
    
      def supplier_params
        params.require(:supplier).permit(:nombre, :contacto, :telefono, :email)
      end
    end
    
  
  end
end