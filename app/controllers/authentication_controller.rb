class AuthenticationController < ApplicationController
  skip_before_action :authenticate_request, only: [:create]

  # POST /api/authenticate
  def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: user.id)
      render json: { token: token, user: { id: user.id, nombre: user.nombre, email: user.email, rol: user.rol } }, status: :ok
    else
      render json: { error: 'Invalid email or password' }, status: :unauthorized
    end
  end
end
