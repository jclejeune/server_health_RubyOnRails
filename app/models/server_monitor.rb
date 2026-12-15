class ServerMonitor < ApplicationRecord
  DISPLAY_HISTORY_SIZE = 14

  belongs_to :user

  has_many :server_checks, -> { order(created_at: :asc) }, dependent: :destroy

  def recent_checks
    server_checks
      .where(created_at: Rails.application.config.x.server_health_started_at..)
      .reorder(created_at: :desc, id: :desc)
      .limit(DISPLAY_HISTORY_SIZE)
      .reverse
  end
end
