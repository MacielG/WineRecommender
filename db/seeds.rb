require 'faker'

# Clear existing data
[Recommendation, Report, Wine, Winery, WineRoute, User].each(&:delete_all)

puts "Creating users..."
users = []
5.times do |i|
  user = User.create!(
    email: "user#{i+1}@example.com",
    password: "password123",
    password_confirmation: "password123",
    name: Faker::Name.name,
    preferences: {
      grape_types: Wine::GRAPE_TYPES.sample(3),
      regions: Wine::REGIONS.sample(3),
      max_price: [50, 100, 150, 200].sample,
      min_rating: [3.0, 3.5, 4.0].sample,
      flavor_profile: []
    }
  )
  users << user
  puts "  Created user: #{user.email}"
end

puts "\nCreating wines..."
wines = []
wine_names = [
  "Château Margaux", "Opus One", "Penfolds Grange", "Barossa Shiraz",
  "Cloudy Bay Sauvignon Blanc", "Pinot Noir Réserve", "Cabernet Supreme",
  "Merlot Dynasty", "Chardonnay Heritage", "Riesling Kabinett",
  "Grenache Old Vine", "Tempranillo Crianza", "Douro Port", "Grüner Veltliner",
  "Albariño Coastal", "Barbera d'Alba", "Nebbiolo", "Amarone",
  "Brunello di Montalcino", "Barolo Classico"
]

50.times do |i|
  wine = Wine.create!(
    name: wine_names[i % wine_names.length] + " #{i+1}",
    grape_type: Wine::GRAPE_TYPES.sample,
    region: Wine::REGIONS.sample,
    country: ["France", "USA", "Australia", "Italy", "Spain", "Germany", "Portugal", "Argentina", "Chile", "New Zealand"].sample,
    price: Faker::Commerce.price(range: 15..300),
    rating: rand(2.5..5.0).round(1),
    review_count: rand(10..500),
    description: Faker::Lorem.paragraphs(number: 2).join("\n"),
    vintage_year: (2015..2023).to_a.sample.to_s,
    producer: Faker::Company.name,
    chemical_composition: {
      alcohol: rand(11.0..16.0).round(1),
      acidity: rand(4.0..8.0).round(1),
      tannins: rand(100..800),
      residual_sugar: rand(0.5..20.0).round(1)
    },
    flavor_notes: ["fruity", "dry", "bold", "smooth", "crisp", "floral", "spicy"].sample(3)
  )
  wines << wine
  puts "  Created wine: #{wine.name}" if (i + 1) % 10 == 0
end

puts "\nCreating wineries..."
winery_names = [
  "Château Bordeaux", "Napa Valley Estate", "Barossa Vineyard",
  "Tuscany Wines", "Rhine Valley Winery", "Douro Valley Lodge",
  "Rioja Heritage", "Mosel Wines", "Margaret River Estate",
  "Hunter Valley Premium"
]

winery_regions = [
  "Bordeaux", "Napa Valley", "Barossa Valley", "Tuscany", "Mosel Valley",
  "Douro Valley", "Rioja", "Alsace", "Margaret River", "Hunter Valley"
]

winery_countries = ["France", "USA", "Australia", "Italy", "Germany", "Portugal", "Spain"]

10.times do |i|
  winery = Winery.create!(
    name: winery_names[i],
    region: winery_regions[i],
    country: winery_countries[i % winery_countries.length],
    description: Faker::Lorem.paragraphs(number: 2).join("\n"),
    website: "https://www.#{Faker::Internet.domain_name}",
    phone: Faker::PhoneNumber.phone_number,
    email: Faker::Internet.email,
    address: Faker::Address.full_address,
    latitude: rand(-90.0..90.0).round(4),
    longitude: rand(-180.0..180.0).round(4)
  )
  puts "  Created winery: #{winery.name}"
end

puts "\nCreating recommendations..."
users.each do |user|
  Recommendation.generate_for_user(user)
  puts "  Generated recommendations for: #{user.email}"
end

puts "\nSeed data created successfully!"
puts "Users created: #{User.count}"
puts "Wines created: #{Wine.count}"
puts "Wineries created: #{Winery.count}"
puts "Recommendations created: #{Recommendation.count}"
