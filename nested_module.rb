# practice_constants.rb
# Single-file Ruby practice para sa constants, modules, at nested namespaces

module App
  module Config
    APP_NAME = "ShopMate".freeze
    ENV_MODE = "development".freeze
    MAX_ITEMS_PER_PAGE = 20
  end

  module Api
    BASE_URL = "https://api.example.com".freeze
    VERSION = "v2".freeze
    TIMEOUT_SECONDS = 15
    DEFAULT_HEADERS = {
      "Content-Type" => "application/json",
      "Accept" => "application/json"
    }.freeze

    def self.endpoint(path)
      clean_path = path.sub(%r{\A/+}, "")
      "#{BASE_URL}/#{VERSION}/#{clean_path}"
    end

    def self.request_summary(path)
      {
        app: App::Config::APP_NAME,
        url: endpoint(path),
        timeout: "#{TIMEOUT_SECONDS}s",
        headers: DEFAULT_HEADERS
      }
    end
  end
end

# --- Pagsubok ng code ---
puts "App: #{App::Config::APP_NAME} (#{App::Config::ENV_MODE})"
puts "Endpoint: #{App::Api.endpoint('/users')}"
puts "Timeout: #{App::Api::TIMEOUT_SECONDS}s"
puts "Summary: #{App::Api.request_summary('orders')}"

# --- Practice checks (puwede mong baguhin at i-run ulit) ---
puts "\n--- Practice Checks ---"
puts "Valid page size 15? #{(1..App::Config::MAX_ITEMS_PER_PAGE).cover?(15)}"
puts "Valid page size 50? #{(1..App::Config::MAX_ITEMS_PER_PAGE).cover?(50)}"