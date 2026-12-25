require "test_helper"

class AcceptedEmailsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @accepted_email = accepted_emails(:one)
    @guild = guilds(:one)
    @token = "token"
    @headers = { "Authorization" => "Token #{@token}" }
  end

  # test "should get index" do
  #   get guild_accepted_emails_url, headers: @headers, as: :json
  #   assert_response :success
  # end

  # test "should create accepted_email" do
  #   assert_difference("AcceptedEmail.count") do
  #     post accepted_emails_url, params: { accepted_email: { domains: @accepted_email.domains } }, as: :json
  #   end
  #
  #   assert_response :created
  # end

  test "should show accepted_email" do
    get guild_accepted_email_url(@guild, @accepted_email), headers: @headers, as: :json
    assert_response :success
  end

  test "should update accepted_email" do
    patch guild_accepted_email_url(@guild, @accepted_email), headers: @headers, params: { accepted_email: { domains: @accepted_email.domains } }, as: :json
    assert_response :success
  end

  # test "should destroy accepted_email" do
  #   assert_difference("AcceptedEmail.count", -1) do
  #     delete accepted_email_url(@accepted_email), as: :json
  #   end
  #
  #   assert_response :no_content
  # end
end
