Rails.application.routes.draw do
  get "posts/index"
  get "posts/show"
  get "posts/new"
  root "posts#index"
  resources :posts, only: [:index, :show, :new, :create, :destroy]
end
