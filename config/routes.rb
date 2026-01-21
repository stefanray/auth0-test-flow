Rails.application.routes.draw do
  # Auth0 routes
  get '/auth/auth0/callback', to: 'auth0#callback'
  get '/auth/failure', to: 'auth0#failure'
  get '/logout', to: 'auth0#logout'

  # Application routes
  get '/protected', to: 'home#protected'

  root 'home#index'
end
