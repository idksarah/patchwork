class AddAirtableRecordIdToProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :projects, :airtable_record_id, :string
  end
end
