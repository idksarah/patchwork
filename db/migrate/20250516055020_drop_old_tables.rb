class DropOldTables < ActiveRecord::Migration[8.0]
  def change
    drop_table :projects, :project_memberships, :invitations, :project_contributions, :contributions
  end
end
