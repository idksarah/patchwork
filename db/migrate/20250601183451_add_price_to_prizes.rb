class AddPriceToPrizes < ActiveRecord::Migration[8.0]
  def change
    add_column :prizes, :price, :integer, default: 1, null: false
  end
end
