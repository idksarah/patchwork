class Project < ApplicationRecord
  belongs_to :creator, class_name: "User", foreign_key: "created_by_id"
  has_many :project_memberships
  has_many :users, through: :project_memberships
  has_many :contributions
end
