class CreateWineries < ActiveRecord::Migration[7.1]
  def change
    create_table :wineries do |t|
      t.string :name, null: false
      t.string :region
      t.string :country
      t.text :description
      t.string :website
      t.string :phone
      t.string :email
      t.string :address
      t.float :latitude
      t.float :longitude
      t.string :image_url
      t.datetime :created_at, null: false
      t.datetime :updated_at, null: false

      t.index :name
      t.index :region
      t.index [:latitude, :longitude]
    end
  end
end
