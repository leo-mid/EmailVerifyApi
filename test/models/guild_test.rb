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

  test "generates a slug from the name" do
    guild = Guild.create!(serverId: 1416162099553370151, saveRoles: true, logEmails: true)

    assert_equal "1416162099553370151", guild.slug
  end

  test "can be found by slug" do
    assert_equal guilds(:one), Guild.friendly.find("1416162099553370152")
  end
end
