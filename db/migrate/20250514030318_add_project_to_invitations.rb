class AddProjectToInvitations < ActiveRecord::Migration[8.0]
  def change
    add_reference :invitations, :project, null: false, foreign_key: true
  end
end
