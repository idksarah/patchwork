class CreateInvitations < ActiveRecord::Migration[8.0]
  def change
    create_table :invitations do |t|
      t.references :sender, foreign_key: { to_table: :users }
      t.string :recipient_email
      t.string :token
      t.boolean :accepted

      t.timestamps
    end
  end
end
