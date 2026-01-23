Rails.application.routes.draw do
  get "activities/create"
  devise_for :users
  get "pages/home"
  get "about", to: "pages#about", as: :about
  resources :trips do
    resources :activities, only: [:create, :destroy]
    resources :hotels, only: [:create, :destroy]
    resources :reviews, only: [:create, :destroy]
    member do
      post :clone
      patch :toggle_public
      get :hotels_partial
      get :activities_partial
      get :reviews_partial
    end
  end

  get 'discover', to: 'discover#index', as: :discover
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "pages#home"
end
