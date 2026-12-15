class CheckAllServerMonitorsJob < ApplicationJob
  queue_as :default

  def perform
    ServerMonitor.find_each do |server_monitor|
      CheckServerMonitorJob.perform_later(server_monitor.id)
    end
  end
end
