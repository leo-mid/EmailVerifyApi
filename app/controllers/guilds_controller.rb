class GuildsController < ApplicationController
  before_action :set_guild, only: %i[ show update destroy ]

  # GET /guilds
  def index
    @guilds = Guild.all

    render json: @guilds
  end

  # GET /guilds/1
  def show
    render json: @guild
  end

  # POST /guilds
  def create
    @guild = Guild.new(guild_params)
    @accepted_email = @guild.accepted_emails.new

    if @guild.save
      @accepted_email.save
      render json: @guild, status: :created, location: @guild
    else
      render json: @guild.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /guilds/1
  def update
    if guild_params[:server_id] != @guild.server_id
      render json: { error: "server_id cannot be changed" }, status: :unprocessable_content
      return
    end

    if @guild.update(guild_params)
      render json: @guild
    else
      render json: @guild.errors, status: :unprocessable_content
    end
  end

  # DELETE /guilds/1
  def destroy
    @guild.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_guild
      @guild = Guild.friendly.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def guild_params
      params.expect(guild: [ :server_id, :save_roles, :log_emails, :send_verify_message, :verified_role, :log_channel_id ])
    end
end
