class AddMonitorCreatedAtIndexToServerChecks < ActiveRecord::Migration[8.1]
  def change
    add_index :server_checks, %i[ server_monitor_id created_at ]
  end
end
