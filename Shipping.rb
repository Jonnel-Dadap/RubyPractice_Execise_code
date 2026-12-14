module ShippingConfig
  DEFAULT_CURRENCY = "PHP".freeze
  BASE_FEE = 60.0

  # Naka-.freeze para hindi aksidenteng ma-mutate ang hash at values nito
  ZONE_RATES = {
    metro_manila: 0.0,
    luzon: 45.0,
    visayas: 90.0,
    mindanao: 110.0
  }.freeze

  SUPPORTED_COURIERS = %w[J&T Flash NinjaVan].freeze

  def self.calculate_fee(zone, courier)
    unless SUPPORTED_COURIERS.include?(courier)
      raise ArgumentError, "Hindi supported ang courier na '#{courier}'"
    end

    rate = ZONE_RATES.fetch(zone) do
      raise KeyError, "Walang shipping rate para sa zone na '#{zone}'"
    end

    BASE_FEE + rate
  end
end


puts "Currency: #{ShippingConfig::DEFAULT_CURRENCY}"
puts "Couriers: #{ShippingConfig::SUPPORTED_COURIERS.join(', ')}"
puts "Mindanao fee: #{ShippingConfig.calculate_fee(:mindanao, 'J&T')}"