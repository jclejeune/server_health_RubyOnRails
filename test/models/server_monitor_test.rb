require "test_helper"

class ServerMonitorTest < ActiveSupport::TestCase
  test "recent checks only includes checks since the application started without deleting older checks" do
    server_monitor = server_monitors(:one)
    started_at = Rails.application.config.x.server_health_started_at
    old_check = server_monitor.server_checks.create!(
      up: true,
      latency_ms: 20,
      created_at: started_at - 1.minute
    )
    new_check = server_monitor.server_checks.create!(
      up: true,
      latency_ms: 20,
      created_at: started_at + 1.minute
    )

    assert_includes server_monitor.recent_checks, new_check
    assert_not_includes server_monitor.recent_checks, old_check
    assert ServerCheck.exists?(old_check.id)
  end
end
