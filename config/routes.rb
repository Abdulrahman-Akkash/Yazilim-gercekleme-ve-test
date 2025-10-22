Rails.application.routes.draw do
  # API rotalarını v1 (versiyon 1) altında topluyoruz
  namespace :api do
    namespace :v1 do
      resources :authors, only: [:index, :show]
      resources :profiles, only: [:index, :show]
      resources :categories, only: [:index, :create]
      resources :posts, only: [:index, :show, :create]
      resources :comments, only: [:index, :create]
    end
  end
end