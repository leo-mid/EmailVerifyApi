class ApplicationController < ActionController::API
  include ActionController::HttpAuthentication::Token::ControllerMethods
  before_action :authenticate_api_token

  # rate_limit to: 50, within: 5.seconds, with: -> { render json: { error: "Rate limit exceeded" }, status: :too_many_requests }

  private

  def authenticate_api_token
    authenticate_or_request_with_http_token do |token, _options|
      real_token = Rails.application.credentials.dig(:application, :token)
      real_token == token
    end
  end
end
