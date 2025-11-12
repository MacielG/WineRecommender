class CreateWineRoutes < ActiveRecord::Migration[7.1]
  def change
    create_table :wine_routes do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.string :name
      t.text :description
      t.float :total_distance
      t.integer :total_duration
      t.string :route_data, limit: 5000
      t.jsonb :waypoints, default: []
      t.datetime :created_at, null: false
      t.datetime :updated_at, null: false

      t.index :user_id
      t.index :created_at
    end
  end
end
