FactoryBot.define do
  factory :recommendation do
    user
    wine
    score { rand(50.0..99.0).round(2) }
    reason { "Matches your preferred grape type" }
    rank { 1 }
    generated_at { Time.current }
  end
end
