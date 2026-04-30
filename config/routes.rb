# config/routes.rb
Rails.application.routes.draw do
  resources :todos do
    member do
      patch :toggle   # สร้าง PATCH /todos/:id/toggle
    end
  end

  # Login page
  get "/login", to: "login#index"

  # OmniAuth callback
  get "/auth/:provider/callback", to: "sessions#create"
  get "/auth/failure", to: redirect("/login")

  # Logout
  delete "/logout", to: "sessions#destroy", as: :logout

  root "login#index"
end
