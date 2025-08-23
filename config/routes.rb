Rails.application.routes.draw do
  root "posts#index"
  resources :posts, only: [:index, :show, :new, :create, :destroy] do
    post :like, on: :member
  end
end

