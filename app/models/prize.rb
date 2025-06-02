class Prize < ApplicationRecord
  validates :name, :image_url, :description, :remaining, :price, presence: true
end
