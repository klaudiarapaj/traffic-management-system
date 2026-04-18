Rails.application.routes.draw do
  # root dashboard
  root 'notifications#dashboard'

  # dashboard route
  get 'dashboard', to: 'notifications#dashboard', as: :dashboard

  # auth routes
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  # omniauth callbacks
  match '/auth/:provider/callback', to: 'sessions#omniauth', via: %i[get post]
  get '/auth/failure', to: 'sessions#omniauth_failure'
  
  # public notifications
  resources :notifications, only: [:index, :show]
  
  # profile routes
  get 'profile', to: 'users#show', as: 'profile'
  get 'profile/edit', to: 'users#edit', as: 'edit_profile'
  patch 'profile', to: 'users#update'
  
  # admin namespace
  namespace :admin do
    resources :notifications do
      member do
        patch :publish
      end
    end
    resources :vehicles
    resources :fines
  end
  
  # user vehicles and fines
  resources :vehicles, only: [:index, :show] do
    resources :fines, only: [:index, :show] do
      member do
        get :pay
        post :process_payment
      end
    end
  end
  
  # api namespace
  namespace :api do
    resources :notifications, only: [:index, :show]
    resources :fines, only: [:index, :show]
    
    # admin api for fines
    namespace :admin do
      post 'fines/:id/pay', to: 'fines#pay', as: 'fine_payment'
      get 'fines/user/:user_id', to: 'fines#user_fines', as: 'user_fines'
    end
  end
end

