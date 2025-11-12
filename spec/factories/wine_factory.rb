FactoryBot.define do
  factory :wine do
    name { Faker::Name.unique.name }
    grape_type { Wine::GRAPE_TYPES.sample }
    region { Wine::REGIONS.sample }
    country { ["France", "USA", "Australia"].sample }
    price { Faker::Commerce.price(range: 15..300) }
    rating { rand(3.0..5.0).round(1) }
    review_count { rand(10..500) }
    description { Faker::Lorem.paragraph }
    vintage_year { rand(2015..2023).to_s }
    producer { Faker::Company.name }
    chemical_composition do
      {
        alcohol: rand(11.0..16.0).round(1),
        acidity: rand(4.0..8.0).round(1),
        tannins: rand(100..800),
        residual_sugar: rand(0.5..20.0).round(1)
      }
    end
  end
end
