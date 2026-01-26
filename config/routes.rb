Rails.application.routes.draw do
  resources :contacts

  get "/health", to: proc { [200, {}, ["OK"]] }
end
