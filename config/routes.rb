Rails.application.routes.draw do
  devise_for :users

  root "products#index"

  resource :cart, only: [:show]
  resources :cart_items, only: [:create, :destroy]

  resources :orders, only: [] do
    collection do
      get :payment
      post :confirm_payment
    end
  end

  namespace :api do
    resources :products, only: [:index]
  end
end