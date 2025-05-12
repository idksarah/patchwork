class Patch < ApplicationRecord
  validates :name, :image_url, :description, presence: true
end
