Rails.application.routes.draw do
 
  
  root 'pages#home'
  
  resources :customers
  resources :movies
  resources :rentalmovies, only: [:index, :new, :create, :destroy,:show]
  resources :membership
  resources :genres
  get 'signup', to: 'users#new'
  resources :users, except: [:new]
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  
end
