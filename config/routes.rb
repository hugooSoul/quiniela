Rails.application.routes.draw do
  devise_for :users
  
  resources :matches, only: [:index, :new, :create, :show]
  resources :predictions, only: [:create, :index]

  authenticated :user do
    root to: "matches#index", as: :authenticated_root
  end

  devise_scope :user do
    root to: "devise/sessions#new", as: :unauthenticated_root
  end
end