class AddDataToPatch < ActiveRecord::Migration[8.0]
  def change
    add_column :patches, :image_url, :string
    add_column :patches, :name, :string
    add_column :patches, :description, :string
  end
end
