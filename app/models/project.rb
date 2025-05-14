class Project < ApplicationRecord
  belongs_to :user
  belongs_to :patch
  has_many :project_memberships
  has_many :users
  belongs_to :project
  validates :user, presence: true
  validates :patch, presence: true
end
