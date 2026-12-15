require "net/http"
require "uri"
require "openssl"

class CheckServerMonitorJob < ApplicationJob
  queue_as :default

  TIMEOUT_SECONDS = 5

  def perform(server_monitor_id)
    server_monitor = ServerMonitor.find_by(id: server_monitor_id)
    return unless server_monitor

    up = false
    uri = nil
    started_at = monotonic_time

    begin
      uri = normalize_uri(server_monitor.url)
      response = check_url(uri)

      # 2xx et 3xx = serveur joignable
      up = response.code.to_i.between?(200, 399)
    rescue URI::InvalidURIError,
           ArgumentError,
           SocketError,
           SystemCallError,
           Timeout::Error,
           OpenSSL::SSL::SSLError,
           EOFError,
           Net::ProtocolError
      up = false
    end

    latency_ms = ((monotonic_time - started_at) * 1000).round if uri

    server_monitor.server_checks.create!(
      up: up,
      latency_ms: latency_ms
    )
  end

  private

  # Ajoute automatiquement https:// à google.com, facebook.fr, etc.
  def normalize_uri(raw_url)
    value = raw_url.to_s.strip

    unless value.match?(%r{\A[a-z][a-z0-9+\-.]*://}i)
      value = "https://#{value}"
    end

    uri = URI.parse(value)

    unless uri.is_a?(URI::HTTP) && uri.host.present?
      raise URI::InvalidURIError, "URL HTTP(S) invalide"
    end

    uri
  end

  def check_url(uri)
    # HEAD évite de télécharger toute la page.
    response = send_request(
      uri,
      Net::HTTP::Head.new(uri.request_uri, request_headers)
    )

    # Certains serveurs refusent HEAD : on essaie alors GET.
    if %w[405 501].include?(response.code)
      response = send_request(
        uri,
        Net::HTTP::Get.new(uri.request_uri, request_headers)
      )
    end

    response
  end

  def send_request(uri, request)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = uri.scheme == "https"
    http.open_timeout = TIMEOUT_SECONDS
    http.read_timeout = TIMEOUT_SECONDS
    http.write_timeout = TIMEOUT_SECONDS if http.respond_to?(:write_timeout=)

    http.start { |connection| connection.request(request) }
  end

  def request_headers
    {
      "User-Agent" => "ServerHealth/1.0",
      "Accept" => "*/*"
    }
  end

  # Garde uniquement les 15 contrôles les plus récents.
  # def keep_last_checks(server_monitor)
  #   old_check_ids = server_monitor.server_checks
  #     .order(created_at: :desc, id: :desc)
  #     .offset(HISTORY_SIZE)
  #     .pluck(:id)

  #   ServerCheck.where(id: old_check_ids).delete_all if old_check_ids.any?
  # end

  def monotonic_time
    Process.clock_gettime(Process::CLOCK_MONOTONIC)
  end
end
