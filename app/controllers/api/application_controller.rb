class Api::ApplicationController < ApplicationController
  respond_to :json
  before_action :authenticate_api_user!
  before_action :set_default_url_options

  private

  def authenticate_api_user!
    head(:unauthorized) unless signed_in?
  end

  def set_default_url_options
    Rails.application.routes.default_url_options[:host] = request.host_with_port
  end
end
