FactoryBot.define do
  factory :user do
    email { Faker::Internet.unique.email }
    password { "password123" }
    password_confirmation { "password123" }
    name { Faker::Name.name }
    preferences do
      {
        grape_types: ["Cabernet Sauvignon", "Merlot"],
        regions: ["Bordeaux", "Napa Valley"],
        max_price: 150,
        min_rating: 3.5,
        flavor_profile: []
      }
    end
  end
end
