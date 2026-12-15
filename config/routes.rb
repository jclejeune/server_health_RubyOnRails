Rails.application.routes.draw do
  mount ActionCable.server => "/cable"

  # Connexion / déconnexion
  resource :session

  # Réinitialisation du mot de passe
  resources :passwords, param: :token

  # Inscription
  get "register", to: "registrations#new", as: :register
  post "register", to: "registrations#create"

  # CRUD des serveurs à surveiller
  resources :server_monitors

  # Tableau de bord
  get "dashboard/index"

  # Vérification de l’état de l’application
  get "up" => "rails/health#show", as: :rails_health_check

  # Fichiers PWA dynamiques
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Page principale
  root "dashboard#index"
end
