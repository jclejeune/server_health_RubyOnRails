class ServerMonitor < ApplicationRecord
  DISPLAY_HISTORY_SIZE = 14

  belongs_to :user

  has_many :server_checks, -> { order(created_at: :asc) }, dependent: :destroy

  def recent_checks
    server_checks
      .reorder(created_at: :desc, id: :desc)
      .limit(DISPLAY_HISTORY_SIZE)
      .reverse
  end
end
