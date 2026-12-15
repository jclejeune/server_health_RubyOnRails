class CreateServerChecks < ActiveRecord::Migration[8.1]
  def change
    create_table :server_checks do |t|
      t.references :server_monitor, null: false, foreign_key: true
      t.boolean :up
      t.integer :latency_ms

      t.timestamps
    end
  end
end
