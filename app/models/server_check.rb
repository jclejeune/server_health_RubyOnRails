class ServerCheck < ApplicationRecord
  belongs_to :server_monitor

  after_create_commit :broadcast_server_status

  private

  def broadcast_server_status
    monitor = server_monitor
    monitor.broadcast_replace_to(
      [ monitor.user, :server_monitors ],
      target: "server_monitor_#{monitor.id}",
      partial: "server_monitors/server_row",
      locals: { server: monitor }
    )
  end
end
