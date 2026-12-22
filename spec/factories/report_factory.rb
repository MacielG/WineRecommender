FactoryBot.define do
  factory :report do
    user
    report_type { %w(pdf csv).sample }
    status { 'pending' }
  end
end
