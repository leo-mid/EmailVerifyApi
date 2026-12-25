class AcceptedEmailsController < ApplicationController
  before_action :set_accepted_email, only: %i[ show update add ]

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

  # Put /guilds/1/accepted_emails/1/add
  # @param String domain
  def add
    email = params[:domain]
    if email.class == String
      email = email.downcase!
      email = email.strip!
      email = email.delete("<@>")
      @accepted_email.domains << email
      if @accepted_email.save
        render json: @accepted_email, status: :created, location: @accepted_email
      else
        render json: @accepted_email.errors, status: :unprocessable_content
      end
    else
      render json: { error: "Invalid domain" }, status: :unprocessable_content
    end
  end

  # PUT /guilds/1/accepted_emails/1/remove
  # @param String domain
  def remove
    email = params[:domain]
    if email.class == String
      email = email.downcase!
      email = email.strip!
      email = email.delete("<@>")
      @accepted_email.domains.delete(email)
      if @accepted_email.save
        render json: @accepted_email, status: :created, location: @accepted_email
      else
        render json: @accepted_email.errors, status: :unprocessable_content
      end
    else
      render json: { error: "Invalid domain" }, status: :unprocessable_content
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
