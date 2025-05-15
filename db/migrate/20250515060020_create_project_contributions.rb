class CreateProjectContributions < ActiveRecord::Migration[8.0]
  def change
    create_table :project_contributions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :project, null: false, foreign_key: true
      t.text :description

      t.timestamps
    end
  end
end
