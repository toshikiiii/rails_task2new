Rails.application.routes.draw do
  devise_for :users
  devise_scope :user do
    get "users/edit" => "devise/registrations#edit"
    put "users" => "devise/registrations#update"
  end

  resources :users, only: [:index, :show] do
    resources :rooms, only: [:new, :create, :index, :edit, :update, :destroy]
    resources :reservations, only: [:index]
  end

  resources :rooms do
    collection do
  resources :reservations, only: [:new, :create, :show]
      get :search   
    end

    resources :reservations, only: [:new, :create, :index, :show] do
      post :confirm, on: :collection
    end
  end

  # プロフィール／アカウント独自編集ルート
  get  '/profile/edit', to: 'users#profile_edit',  as: 'profile_edit'
  patch '/profile',     to: 'users#profile_update', as: 'profile_update'

  get  '/account/edit', to: 'users#account_edit',  as: 'account_edit'
  patch '/account',     to: 'users#account_update', as: 'account_update'

  root to: 'home#index'
end