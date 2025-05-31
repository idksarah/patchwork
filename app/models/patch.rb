class Patch < ApplicationRecord
  validates :name, :image_url, :description, presence: true
  has_many :projects, dependent: :destroy
end
