
# frozen_string_literal: true

class Cache
  def initialize
    @storage = {}
    @hits = 0
    @misses = 0
  end

  # Store data with expiration time
  def set(key, value, ttl = 60)
    @storage[key] = {
      value: value,
      expires_at: Time.now + ttl
    }

    puts "Stored successfully: #{key}"
  end

  # Retrieve cached data
  def get(key)
    item = @storage[key]

    if item.nil?
      @misses += 1
      puts "Cache Miss: #{key}, Try again"
      return nil
    end

    if Time.now >= item[:expires_at]
      @storage.delete(key)
      @misses += 1
      puts "Cache Expired: #{key}, Try again"
      return nil
    end

    @hits += 1
    puts "Cache Hit: #{item[:value]}"
    item[:value]
  end

  # Delete specific cache
  def delete(key)
    if @storage.delete(key)
      puts "Deleted: #{key}"
    else
      puts "Key not found: #{key}"
    end
  end

  # Clear all cache
  def clear
    @storage.clear
    puts "All cache cleared."
  end

  # Display cache statistics
  def stats
    puts "\n--- Cache Statistics ---"
    puts "Stored Items: #{@storage.size}"
    puts "Cache Hits: #{@hits}"
    puts "Cache Misses: #{@misses}"
    puts "Total Requests: #{@hits + @misses}"
    puts "------------------------"
  end

  # Display all valid cache entries
  def show_all
    puts "\n--- Cached Data ---"

    @storage.each do |key, item|
      if Time.now < item[:expires_at]
        remaining = (item[:expires_at] - Time.now).round(2)

        puts "#{key}: #{item[:value]} (#{remaining}s remaining)"
      end
    end
  end
end

# Initialize cache
cache = Cache.new

# Main menu
loop do
  puts "\n===== RUBY CACHE SIMULATOR ====="
  puts "1. Set Cache"
  puts "2. Get Cache"
  puts "3. Delete Cache"
  puts "4. Clear Cache"
  puts "5. Show All Cache"
  puts "6. Cache Statistics"
  puts "7. Exit"
  print "Choose an option: "

  choice = gets.chomp

  case choice
  when "1"
    print "Enter key: "
    key = gets.chomp

    print "Enter value: "
    value = gets.chomp

    print "Enter TTL (seconds): "
    ttl = gets.chomp.to_i

    if ttl <= 0
      puts "TTL must be greater than zero."
    else
      cache.set(key, value, ttl)
    end

  when "2"
    print "Enter key: "
    key = gets.chomp

    cache.get(key)

  when "3"
    print "Enter key: "
    key = gets.chomp

    cache.delete(key)

  when "4"
    cache.clear

  when "5"
    cache.show_all

  when "6"
    cache.stats

  when "7"
    puts "Exiting Cache Simulator..."
    break

  else
    puts "Invalid option. Try again."
    puts "example: 1 for Set Cache, 2 for Get Cache, etc."
  end
end
