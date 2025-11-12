class HealthChecksController < ApplicationController
  skip_before_action :authenticate_user!

  def index
    render json: { status: 'ok', timestamp: Time.current }
  end
end
