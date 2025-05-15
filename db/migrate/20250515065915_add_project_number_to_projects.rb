class AddProjectNumberToProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :projects, :project_number, :integer
  end
end
