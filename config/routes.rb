Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  # Defines the root path route ("/")
  root "pages#home"
  get "about", to: "pages#about"
  get "signup", to: "users#new"
  resources :users
  resources :articles
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  #   Prefix         Verb    URI Pattern                  Controller#Action
  # articles       GET     /articles                    articles#index
  #                POST    /articles                    articles#create
  # new_article    GET     /articles/new                articles#new
  # edit_article   GET     /articles/:id/edit           articles#edit
  # article        GET     /articles/:id                articles#show
  #                PATCH   /articles/:id                articles#update
  #                PUT     /articles/:id                articles#update
  #                DELETE  /articles/:id                articles#destroy

  # Controller#Action | users#new
  # Prefix            | users
  # URI               | /users(.:format)
  # Controller#Action | users#index
  # URI               | /users(.:format)
  # Controller#Action | users#create
  # URI               | /users/new(.:format)
  # Controller#Action | users#new
  # URI               | /users/:id/edit(.:format)
  # Controller#Action | users#edit
  # URI               | /users/:id(.:format)
  # Controller#Action | users#show
  # URI               | /users/:id(.:format)
  # Controller#Action | users#update
  # URI               | /users/:id(.:format)
  # Controller#Action | users#update
  # URI               | /users/:id(.:format)
  # Controller#Action | users#destroy
end
