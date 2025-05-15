class Project < ApplicationRecord
  has_many :project_contributions
  has_many :users, through: :project_contributions
  # belongs_to :user
  # belongs_to :patch
  # has_many :project_memberships
  # has_many :users
  # belongs_to :project
  # validates :user, presence: true
  # validates :patch, presence: true
  before_create :set_project_number

  def set_project_number
  self.project_number ||= Project.maximum(:project_number).to_i + 1
end

  def add_collaborator(user)
    self.collaborators << user.id unless collaborators.include?(user.id)
    save!
  end
end
