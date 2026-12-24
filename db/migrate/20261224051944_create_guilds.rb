class CreateGuilds < ActiveRecord::Migration[8.1]
  def change
    create_table :guilds do |t|
      t.bigint :serverId, null: false
      t.boolean :saveRoles
      t.boolean :logEmails

      t.timestamps
    end

    add_index :guilds, :serverId, unique: true
  end
end
