# practice_query.rb
# Single-file Ruby practice: methods and fast constant lookups

module Catalog
  # Master list of products (frozen to prevent accidental changes)
  ITEMS = [
    { code: "PRD-01", name: "Mechanical Keyboard", category: "Peripherals", price: 2_800, stock: 12 }.freeze,
    { code: "PRD-02", name: "USB-C Hub",           category: "Peripherals", price: 1_150, stock: 0  }.freeze,
    { code: "PRD-03", name: "Desk Lamp",           category: "Workspace",   price: 950,   stock: 8  }.freeze,
    { code: "PRD-04", name: "Monitor Riser",       category: "Workspace",   price: 1_650, stock: 5  }.freeze,
    { code: "PRD-05", name: "Webcam HD",           category: "Peripherals", price: 2_100, stock: 3  }.freeze
  ].freeze

  # Pre-indexed lookup table by product code (O(1) lookup instead of scanning ITEMS)
  BY_CODE = ITEMS.each_with_object({}) { |item, map| map[item[:code]] = item }.freeze

  module Query
    # Find one product by code
    def self.find_by_code(code)
      BY_CODE[code.to_s.upcase]
    end

    # Filter products by category, with optional in-stock filter
    def self.by_category(category, in_stock_only: false)
      target = category.to_s.downcase
      ITEMS.select do |item|
        matches_category = item[:category].downcase == target
        in_stock_only ? (matches_category && item[:stock] > 0) : matches_category
      end
    end

    # Filter products within a price range
    def self.by_price_range(min_price, max_price)
      range = (min_price..max_price)
      ITEMS.select { |item| range.cover?(item[:price]) }
    end

    # Compute inventory totals on demand
    def self.inventory_summary
      {
        total_products: ITEMS.size,
        total_units: ITEMS.sum { |item| item[:stock] },
        total_value: ITEMS.sum { |item| item[:price] * item[:stock] },
        out_of_stock: ITEMS.count { |item| item[:stock].zero? }
      }
    end
  end
end

# Run sample queries
puts "Find PRD-03: #{Catalog::Query.find_by_code('prd-03').inspect}"
puts "In-stock Peripherals: #{Catalog::Query.by_category('Peripherals', in_stock_only: true).map { |i| i[:name] }}"
puts "Price 1000..2500: #{Catalog::Query.by_price_range(1_000, 2_500).map { |i| i[:name] }}"
puts "Summary: #{Catalog::Query.inventory_summary}"