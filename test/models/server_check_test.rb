require "test_helper"

class ServerCheckTest < ActiveSupport::TestCase
  include ActionCable::TestHelper

  test "broadcasts its server status to that user's stream after commit" do
    server_monitor = server_monitors(:one)
    stream = Turbo::StreamsChannel.send(:stream_name_from, [ server_monitor.user, :server_monitors ])

    assert_broadcasts stream, 1 do
      server_monitor.server_checks.create!(up: true, latency_ms: 42)
    end
  end
end
