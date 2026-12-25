class AcceptedEmailsController < ApplicationController
  before_action :set_accepted_email, only: %i[ show update ]

  # GET /accepted_emails
  # def index
  #   @accepted_emails = AcceptedEmail.all
  #
  #   render json: @accepted_emails
  # end

  # GET /accepted_emails/1
  def show
    render json: @accepted_email
  end

  # POST /accepted_emails
  # def create
  #   @accepted_email = AcceptedEmail.new(accepted_email_params)
  #
  #   if @accepted_email.save
  #     render json: @accepted_email, status: :created, location: @accepted_email
  #   else
  #     render json: @accepted_email.errors, status: :unprocessable_content
  #   end
  # end

  # PATCH/PUT /accepted_emails/1
  def update
    if @accepted_email.update(accepted_email_params)
      render json: @accepted_email
    else
      render json: @accepted_email.errors, status: :unprocessable_content
    end
  end

  # DELETE /accepted_emails/1
  # def destroy
  #   @accepted_email.destroy!
  # end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_accepted_email
      @accepted_email = AcceptedEmail.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def accepted_email_params
      params.expect(accepted_email: [ :guild_id, domains: [] ])
    end
end
