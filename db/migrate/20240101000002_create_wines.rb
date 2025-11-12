class CreateWines < ActiveRecord::Migration[7.1]
  def change
    create_table :wines do |t|
      t.string :name, null: false
      t.string :grape_type
      t.string :region
      t.string :country
      t.decimal :price, precision: 8, scale: 2
      t.float :rating, default: 0.0
      t.integer :review_count, default: 0
      t.text :description
      t.jsonb :chemical_composition, default: {
        alcohol: 0.0,
        acidity: 0.0,
        tannins: 0.0,
        residual_sugar: 0.0
      }
      t.jsonb :flavor_notes, default: []
      t.string :vintage_year
      t.string :producer
      t.string :image_url
      t.integer :user_id
      t.datetime :created_at, null: false
      t.datetime :updated_at, null: false

      t.index :name
      t.index :region
      t.index :grape_type
      t.index :user_id
      t.index :rating
      t.index :price
    end

    add_foreign_key :wines, :users, on_delete: :nullify
  end
end
