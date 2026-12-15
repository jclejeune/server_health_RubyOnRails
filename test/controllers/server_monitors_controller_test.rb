require "test_helper"

class ServerMonitorsControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in_as users(:one)
    @server_monitor = server_monitors(:one)
  end

  test "should get index" do
    get server_monitors_url
    assert_response :success
  end

  test "should get new" do
    get new_server_monitor_url
    assert_response :success
  end

  test "should create server_monitor" do
    assert_difference("ServerMonitor.count") do
      post server_monitors_url, params: { server_monitor: { url: @server_monitor.url } }
    end

    assert_redirected_to server_monitor_url(ServerMonitor.last)
  end

  test "should show server_monitor" do
    get server_monitor_url(@server_monitor)
    assert_response :success
  end

  test "should get edit" do
    get edit_server_monitor_url(@server_monitor)
    assert_response :success
  end

  test "should update server_monitor" do
    patch server_monitor_url(@server_monitor), params: { server_monitor: { url: @server_monitor.url } }
    assert_redirected_to server_monitor_url(@server_monitor)
  end

  test "should destroy server_monitor" do
    assert_difference("ServerMonitor.count", -1) do
      delete server_monitor_url(@server_monitor)
    end

    assert_redirected_to server_monitors_url
  end
end
