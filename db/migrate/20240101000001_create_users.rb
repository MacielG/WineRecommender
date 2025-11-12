class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :encrypted_password, null: false
      t.string :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      t.string :name
      t.text :bio
      t.jsonb :preferences, default: {
        grape_types: [],
        regions: [],
        max_price: 200,
        min_rating: 3.0,
        flavor_profile: []
      }
      t.string :location
      t.float :latitude
      t.float :longitude
      t.datetime :created_at, null: false
      t.datetime :updated_at, null: false

      t.index :email, unique: true
      t.index :reset_password_token, unique: true
    end
  end
end
