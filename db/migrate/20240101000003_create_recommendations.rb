class CreateRecommendations < ActiveRecord::Migration[7.1]
  def change
    create_table :recommendations do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.references :wine, null: false, foreign_key: { on_delete: :cascade }
      t.float :score, default: 0.0
      t.string :reason
      t.integer :rank
      t.datetime :generated_at
      t.datetime :created_at, null: false
      t.datetime :updated_at, null: false

      t.index [:user_id, :wine_id], unique: true
      t.index [:user_id, :score]
      t.index :generated_at
    end
  end
end
