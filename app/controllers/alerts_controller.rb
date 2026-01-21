module Api
  module V1
    class Api::AlertsController < ApplicationController
      before_action :set_alert, only: [:read]
    
      def index
        render json: Alert.where(estado: "PENDIENTE")
      end
    
      def read
        @alert.update!(estado: "LEIDO")
        render json: @alert
      end
    
      private
    
      def set_alert
        @alert = Alert.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Alerta no encontrada" }, status: :not_found
      end
    end
  end
end
  