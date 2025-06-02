class AddImageUrlToPrize < ActiveRecord::Migration[8.0]
  def change
    add_column :prizes, :image_url, :string, null: false
    remove_column :prizes, :image, :string
  end
end
