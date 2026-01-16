Rails.application.routes.draw do
  resources :lists do
    resources :items, only: [ :create, :update, :destroy ]
  end

  root "lists#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
