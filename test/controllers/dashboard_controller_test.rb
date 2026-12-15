require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in_as users(:one)
  end

  test "should get index" do
    get dashboard_index_url
    assert_response :success
    assert_select "turbo-cable-stream-source"
  end

  test "displays check timestamps in Paris time" do
    check_time = Rails.application.config.x.server_health_started_at + 1.hour
    server_checks(:one).update!(created_at: check_time)

    get dashboard_index_url

    expected_time = check_time.in_time_zone("Europe/Paris").strftime("%d/%m/%Y %H:%M")
    assert_includes response.body, "DOWN — #{expected_time}"
    assert_includes response.body, "Last update"
    assert_includes response.body, expected_time
  end
end
