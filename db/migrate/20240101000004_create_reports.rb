class CreateReports < ActiveRecord::Migration[7.1]
  def change
    create_table :reports do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.string :report_type, null: false
      t.text :description
      t.string :file_path
      t.string :status, default: "pending"
      t.datetime :generated_at
      t.datetime :created_at, null: false
      t.datetime :updated_at, null: false

      t.index [:user_id, :created_at]
      t.index :status
    end
  end
end
