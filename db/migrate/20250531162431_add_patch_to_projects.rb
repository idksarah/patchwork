class AddPatchToProjects < ActiveRecord::Migration[8.0]
  def change
    add_reference :projects, :patch, null: false, foreign_key: true
  end
end
