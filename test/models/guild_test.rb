require "test_helper"

class GuildTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end

  test "validates serverId not nil" do
    guild = Guild.new(logEmails: true, saveRoles: true, serverId: nil)
    assert_not guild.valid?
  end

  test "validates serverId not unique" do
    guild = Guild.new(logEmails: true, saveRoles: true, serverId: 1416162099553387653)
    assert_not guild.valid?
  end
end
