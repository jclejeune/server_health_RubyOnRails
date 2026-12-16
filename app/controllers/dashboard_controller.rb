class DashboardController < ApplicationController
  def index
    @server_monitors = Current.user.server_monitors.order(:id)
  end
end
