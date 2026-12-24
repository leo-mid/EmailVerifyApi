require "test_helper"

class GuildsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @guild = guilds(:one)
    @token = "token"
    @headers = { "Authorization" => "Token #{@token}" }
  end

  test "should fail to get index" do
    get guilds_url, as: :json
    assert_response :unauthorized
  end

  test "should get index" do
    get guilds_url, headers: @headers, as: :json
    assert_response :success
  end

  test "should create guild" do
    assert_difference("Guild.count") do
      post guilds_url, params: { guild: { log_emails: @guild.log_emails, save_roles: @guild.save_roles, server_id: 2835823572987 } }, headers: @headers, as: :json
    end

    assert_response :created
  end

  test "should not create guild with invalid server_id" do
    assert_no_difference("Guild.count") do
      post guilds_url, params: { guild: { log_emails: @guild.log_emails, save_roles: @guild.save_roles, server_id: nil } }, headers: @headers, as: :json
    end

    assert_response :unprocessable_entity
  end

  test "should not create guild with duplicate server_id" do
    assert_no_difference("Guild.count") do
      post guilds_url, params: { guild: { log_emails: @guild.log_emails, save_roles: @guild.save_roles, server_id: @guild.server_id } }, headers: @headers, as: :json
    end

    assert_response :unprocessable_entity
  end

  test "should show guild" do
    get guild_url(@guild), headers: @headers, as: :json
    assert_response :success
  end

  test "should update guild" do
    patch guild_url(@guild), params: { guild: { log_emails: @guild.log_emails, save_roles: @guild.save_roles, server_id: @guild.server_id } }, headers: @headers, as: :json
    assert_response :success
  end

  test "should not update guild with invalid server_id" do
    patch guild_url(@guild), params: { guild: { log_emails: @guild.log_emails, save_roles: @guild.save_roles, server_id: nil } }, headers: @headers, as: :json
    assert_response :unprocessable_entity
  end

  test "should not update guild with new server_id" do
    patch guild_url(@guild), params: { guild: { log_emails: @guild.log_emails, save_roles: @guild.save_roles, server_id: 2835823572987 } }, headers: @headers, as: :json
    assert_response :unprocessable_entity
  end

  test "should destroy guild" do
    assert_difference("Guild.count", -1) do
      delete guild_url(@guild), headers: @headers, as: :json
    end

    assert_response :no_content
  end
end
