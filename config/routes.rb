Rails.application.routes.draw do
  scope "(:locale)", locale: /en|pt-BR/ do
    devise_for :users
    root "focus_sessions#new"
    resources :focus_sessions, only: [:create, :update, :show]
    get "/auth/:provider/callback", to: "auth_callbacks#spotify"
  end
end
