class AddDemoAndImageUrlToProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :projects, :image_url, :string, null: true
    add_column :projects, :demo_url, :string, null: true
  end
end
