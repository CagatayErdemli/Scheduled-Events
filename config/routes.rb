# config/routes.rb
require "sidekiq/web" # Sidekiq Web UI için

Rails.application.routes.draw do
  # Sidekiq Web UI rotası — Geliştirme ortamında herkes erişebilir,
  # istersen authentication ekleyebilirsin.
  mount Sidekiq::Web => "/sidekiq"

  # Statik sayfa
  get "about", to: "about#index"

  # Şifre güncelleme
  get "password", to: "passwords#edit", as: :edit_password
  patch "password", to: "passwords#update"

  # Kayıt (sign up)
  get "sign_up", to: "registrations#new"
  post "sign_up", to: "registrations#create"

  # Giriş (sign in)
  get "sign_in", to: "sessions#new"
  post "sign_in", to: "sessions#create"

  # Çıkış
  delete "logout", to: "sessions#destroy"

  # Şifre sıfırlama
  get "password/reset", to: "password_resets#new"
  post "password/reset", to: "password_resets#create"
  get "password/reset/edit", to: "password_resets#edit"
  post "password/reset/edit", to: "password_resets#update"

  # Google OAuth callback
  get "/auth/google_oauth2/callback", to: "omniauth_callbacks#google_oauth2"

  # Kaynaklar
  resources :scheduled_events
  resources :google_accounts

  # Ana sayfa
  root to: "main#index"
end
