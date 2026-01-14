Rails.application.routes.draw do
  get 'reviews/new'

  resources :restaurants do
    collection do # static nesting
      get :top
      # get "/restaurants/top", to: "restaurants#top"
    end

    member do # dynamic nesting
      get :chef
      # get "/restaurants/:id/chef", to: "restaurants#chef"
    end

    resources :reviews, only: [:new, :create]
    # get "/restaurants/:restaurant_id/reviews/new", to: "reviews#new"
    # post "/restaurants/:restaurant_id/reviews", to: "reviews#create", as: :restaurant_reviews
  end



  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check


  # Defines the root path route ("/")
  # root "posts#index"
end
