class CreatePrizes < ActiveRecord::Migration[8.0]
  def change
    create_table :prizes do |t|
      t.string :name
      t.text :description
      t.string :image
      t.integer :remaining

      t.timestamps
    end
  end
end
