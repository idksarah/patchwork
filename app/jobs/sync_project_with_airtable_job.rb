class SyncProjectWithAirtableJob < ApplicationJob
  queue_as :default

  def perform(project_id)
    project = Project.find(project_id)
    project.sync_with_airtable!
  end
end
