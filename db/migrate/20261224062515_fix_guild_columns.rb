class FixGuildColumns < ActiveRecord::Migration[8.1]
  def change
    rename_column :guilds, :serverId, :server_id
    rename_column :guilds, :logEmails, :log_emails
    rename_column :guilds, :saveRoles, :save_roles

    add_column :guilds, :log_channel_id, :bigint
    add_column :guilds, :send_verify_message, :boolean
    add_column :guilds, :verified_role, :bigint

  end
end
