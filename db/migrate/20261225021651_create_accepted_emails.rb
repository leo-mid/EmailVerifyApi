class CreateAcceptedEmails < ActiveRecord::Migration[8.1]
  def change
    create_table :accepted_emails do |t|
      t.string :domains, array: true, default: []
      t.references :guild, null: false, foreign_key: true

      t.timestamps
    end
  end
end
