Rails.application.routes.draw do
  get "prizes/index"
  get "prizes/show"
  get "prizes/new"
  get "prizes/create"
  get "prizes/edit"
  get "prizes/update"
  get "prizes/destroy"
  get "invites/accept"
  devise_for :users, controllers: { omniauth_callbacks: "users/omniauth_callbacks" }, skip: [ :sessions, :registrations ]

  resources :projects, only: [ :new, :create, :show, :index ] do
    resources :contributions, only: [ :create, :new ]
  end
  resources :project_memberships, only: [ :create ]

  resources :projects, only: [ :create, :update ] # icl i forgot the earleir resources were here ummm LOL
  resources :contributions
  resources :patches
  resources :threading, only: [ :create, :update ]
  resources :prizes
  resources :prize_purchases, only: [ :create ]

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  get "pages/home"
  root "pages#home"
  get "/intro", to: "pages#intro", as: "user_root"
  get "/submit", to: "pages#submit"
  get "/scrapbook/(:id)", to: "pages#scrapbook", as: "user"
  patch "/scrapbook/(:id)", to: "pages#update" # don't even
  # creates the "WORST rails routing ever", asked to leave hack club
  get "/faq", to: "pages#faq"
  get "/time_tracking", to: "pages#time_tracking"
  get "/prizes", to: "pages#prizes"
  get "/accept", to: "invites#accept"
  get "/slack_auth_redirect", to: "invites#slack_auth_redirect", as: :slack_auth_redirect
  post "projects/join", to: "projects#join", as: :join_project

  devise_scope :user do
    get "sign_in", to: "devise/sessions#new", as: :new_user_session
    get "sign_out", to: "devise/sessions#destroy", as: :destroy_user_session
  end
end
