Rails.application.routes.draw do
  devise_for :users
  
  root "dashboards#index"
  
  namespace :admin do
    resources :wines
  end
  
  resources :wines, only: [:index, :show]
  resources :recommendations, only: [:index, :create]
  resources :reports, only: [:index, :create, :show]
  resources :user_preferences, only: [:edit, :update]
  resources :wineries, only: [:index, :show]
  
  resources :wine_routes, only: [:index, :create, :show] do
    resources :waypoints, only: [:index]
  end

  get "/health", to: "health_checks#index"
end
