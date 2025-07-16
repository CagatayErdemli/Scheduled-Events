Rails.application.routes.draw do
  root "home#index"             # ana sayfa yönlendirmesi
  get "about", to: "pages#about" # hakkında sayfası
end
