
# frozen_string_literal: true

class Product
  attr_reader :id, :name, :price, :quantity

  def initialize(id, name, price, quantity)
    @id = id
    @name = name
    @price = price
    @quantity = quantity
  end

  def add_stock(amount)
    return puts("Invalid stock amount.") if amount <= 0

    @quantity += amount
    puts "#{amount} units added to #{@name}."
  end

  def remove_stock(amount)
    return puts("Invalid quantity.") if amount <= 0
    return puts("Not enough stock.") if amount > @quantity

    @quantity -= amount
    puts "#{amount} units removed from #{@name}."
  end

  def update_price(new_price)
    return puts("Invalid price.") if new_price < 0

    @price = new_price
    puts "#{@name} price updated."
  end

  def total_value
    @price * @quantity
  end

  def low_stock?
    @quantity <= 5
  end

  def display
    puts "ID: #{@id}"
    puts "Name: #{@name}"
    puts "Price: PHP #{@price}"
    puts "Quantity: #{@quantity}"
    puts "Total Value: PHP #{total_value}"

    puts "Status: #{low_stock? ? 'Low Stock' : 'Available'}"
  end
end

class Inventory
  def initialize
    @products = []
  end

  def add_product(product)
    existing = find_product(product.id)

    if existing
      puts "Product ID already exists."
      return
    end

    @products << product
    puts "#{product.name} added successfully."
  end

  def find_product(id)
    @products.find do |product|
      product.id == id
    end
  end

  def search_by_name(keyword)
    results = @products.select do |product|
      product.name.downcase.include?(keyword.downcase)
    end

    if results.empty?
      puts "No matching products found."
      return
    end

    results.each(&:display)
  end

  def remove_product(id)
    product = find_product(id)

    unless product
      puts "Product not found."
      return
    end

    @products.delete(product)
    puts "#{product.name} removed from inventory."
  end

  def show_all_products
    if @products.empty?
      puts "Inventory is empty."
      return
    end

    @products.each do |product|
      puts "\n----------------------"
      product.display
    end
  end

  def show_low_stock
    low_stock_products = @products.select(&:low_stock?)

    if low_stock_products.empty?
      puts "No products with low stock."
      return
    end

    low_stock_products.each(&:display)
  end

  def total_inventory_value
    @products.sum(&:total_value)
  end
end

# Initialize inventory
inventory = Inventory.new

# Add products
inventory.add_product(Product.new(1, "Keyboard", 1500, 10))
inventory.add_product(Product.new(2, "Mouse", 750, 3))
inventory.add_product(Product.new(3, "Monitor", 8500, 7))
inventory.add_product(Product.new(4, "Headset", 1200, 5))

# Perform operations
puts "\n===== ALL PRODUCTS ====="
inventory.show_all_products

puts "\n===== SEARCH PRODUCT ====="
inventory.search_by_name("mouse")

puts "\n===== UPDATE STOCK ====="
product = inventory.find_product(2)
product.add_stock(10) if product

puts "\n===== REMOVE STOCK ====="
product = inventory.find_product(1)
product.remove_stock(2) if product

puts "\n===== LOW STOCK PRODUCTS ====="
inventory.show_low_stock

puts "\n===== INVENTORY VALUE ====="
puts "Total: PHP #{inventory.total_inventory_value}"

puts "\n===== REMOVE PRODUCT ====="
inventory.remove_product(4)
