require 'rails_helper'
require 'sidekiq/testing'

RSpec.describe Report, type: :model do
  let(:user) { create(:user) }
  let(:report) { create(:report, user: user) }

  describe 'validations' do
    it { should validate_presence_of(:user_id) }
    it { should validate_presence_of(:report_type) }
    it { should validate_inclusion_of(:report_type).in_array(%w(pdf csv)).with_message(/is not a valid report type/) }
  end

  describe 'associations' do
    it { should belong_to(:user) }
  end

  describe '#export_as_csv' do
    before do
      create_list(:recommendation, 3, user: user)
    end

    it 'generates CSV content' do
      csv_content = report.export_as_csv
      expect(csv_content).to include("Wine Name")
      expect(csv_content).to include("Grape Type")
      expect(csv_content).to include("Region")
    end
  end

  describe '#export_as_pdf' do
    before do
      create_list(:recommendation, 3, user: user)
    end

    it 'generates PDF document' do
      pdf = report.export_as_pdf
      expect(pdf).to be_a(Prawn::Document)
    end
  end

  describe '#recommendations_data' do
    before do
      create_list(:recommendation, 5, user: user)
    end

    it 'returns recommendations for the user' do
      data = report.recommendations_data
      expect(data.count).to eq(5)
    end

    it 'orders recommendations by score descending' do
      [50, 75, 25].each { |score| create(:recommendation, user: user, score: score) }
      data = report.recommendations_data
      scores = data.map(&:score)
      expect(scores).to eq(scores.sort.reverse)
    end
  end

  describe '#generate_async' do
    before do
      Sidekiq::Testing.fake!
      GenerateReportJob.clear
    end

    it 'enqueues GenerateReportJob with the report id' do
      expect {
        report.generate_async
      }.to change(GenerateReportJob.jobs, :size).by(1)

      expect(GenerateReportJob.jobs.last['args']).to eq([report.id])
    end
  end
end
