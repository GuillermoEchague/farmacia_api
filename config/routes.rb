Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    post 'authenticate', to: 'authentication#create'
    namespace :v1 do
      resources :users
      resources :suppliers

      resources :products do
        resources :batches, only: [:index]
      end

      resources :batches
      resources :inventories, only: [:index, :create]

      resources :sales do
        post :cancel, on: :member
      end

      resources :alerts do
        patch :read, on: :member
      end
    end
  end
end
