class ProjectContribution < ApplicationRecord
  belongs_to :user
  belongs_to :project
end
