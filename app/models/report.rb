class Report < ApplicationRecord
  belongs_to :user

  validates :user_id, :report_type, presence: true
  validates :report_type, inclusion: { in: %w(pdf csv), message: "%{value} is not a valid report type" }

  enum status: { pending: 'pending', processing: 'processing', completed: 'completed', failed: 'failed' }

  scope :recent, -> { order(created_at: :desc) }
  scope :completed, -> { where(status: :completed) }

  def generate_async
    update(status: :pending)
    GenerateReportJob.perform_later(self.id)
  end

  def recommendations_data
    user.recommendations.includes(:wine).top_scored
  end

  def export_as_csv
    require 'csv'
    
    CSV.generate do |csv|
      csv << ["Wine Name", "Grape Type", "Region", "Price", "Rating", "Score", "Reason"]
      
      recommendations_data.each do |rec|
        wine = rec.wine
        csv << [
          wine.name,
          wine.grape_type,
          wine.region,
          wine.price,
          wine.rating,
          rec.score,
          rec.reason
        ]
      end
    end
  end

  def export_as_pdf
    require 'prawn'
    require 'prawn/table'

    Prawn::Document.new do |pdf|
      pdf.text "Wine Recommendations Report", size: 20, style: :bold
      pdf.text "Generated for: #{user.name}", size: 12
      pdf.text "Date: #{Time.current.strftime('%B %d, %Y')}", size: 10
      pdf.move_down(20)

      # Summary
      pdf.text "Summary", size: 14, style: :bold
      pdf.text "Total Recommendations: #{recommendations_data.count}"
      pdf.text "Average Score: #{recommendations_data.average(:score).round(2)}", size: 10
      pdf.move_down(20)

      # Recommendations Table
      pdf.text "Recommendations", size: 14, style: :bold
      
      table_data = [["Wine", "Grape Type", "Region", "Price", "Rating", "Score", "Reason"]]
      recommendations_data.each do |rec|
        table_data << [
          rec.wine.name,
          rec.wine.grape_type,
          rec.wine.region,
          "$#{rec.wine.price}",
          "#{rec.wine.rating}/5",
          "#{rec.score.round(2)}%",
          rec.reason
        ]
      end

      pdf.table(table_data, width: pdf.bounds.width) do |table|
        table.header = true
        table.rows.each do |row|
          row.each do |cell|
            cell.size = 9
          end
        end
      end
    end
  end
end
