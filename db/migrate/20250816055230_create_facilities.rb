class CreateFacilities < ActiveRecord::Migration[6.1]
  def change
    create_table :facilities do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.text :detail
      t.integer :price
      t.string :address

      t.timestamps
    end
  end
end
