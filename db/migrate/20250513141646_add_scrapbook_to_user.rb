class AddScrapbookToUser < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :scrapbook, :json
  end
end
