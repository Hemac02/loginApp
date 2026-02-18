Rails.application.routes.draw do
  get "/dashboard", to: "dashboard#index", as: "dashboard"

  post "/login", to: "sessions#create"
end

