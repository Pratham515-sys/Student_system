Rails.application.routes.draw do
  root "students#index"
  resources :notes
  resources :students
  get "students-export", to: "students#export", as: :export_students
end
