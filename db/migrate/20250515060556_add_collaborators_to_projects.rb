class AddCollaboratorsToProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :projects, :collaborators, :integer, array: true, default: []
  end
end
