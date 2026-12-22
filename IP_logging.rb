
# frozen_string_literal: true

require 'time'
require 'ipaddr'

class IPLogger
  LOG_FILE = 'ip_logs.txt'

  def initialize
    @logs = []
    load_logs
  end

  def record_ip(ip_address)
    unless valid_ip?(ip_address)
      puts "Invalid IP address!"
      return
    end

    log = {
      ip: ip_address,
      timestamp: Time.now.strftime('%Y-%m-%d %H:%M:%S')
    }

    @logs << log

    File.open(LOG_FILE, 'a') do |file|
      file.puts("#{log[:ip]},#{log[:timestamp]}")
    end

    puts "Successfully recorded!"
  end

  def display_logs
    if @logs.empty?
      puts "No logs available."
      return
    end

    puts "\n===== IP LOGS ====="

    @logs.each_with_index do |log, index|
      puts "#{index + 1}. IP: #{log[:ip]}"
      puts "   Time: #{log[:timestamp]}"
    end
  end

  def search_ip(ip_address)
    results = @logs.select do |log|
      log[:ip] == ip_address
    end

    if results.empty?
      puts "IP address not found."
    else
      puts "\nFound #{results.length} record(s):"

      results.each do |log|
        puts "#{log[:ip]} - #{log[:timestamp]}"
      end
    end
  end

  def count_ip(ip_address)
    count = @logs.count do |log|
      log[:ip] == ip_address
    end

    puts "#{ip_address} accessed #{count} time(s)."
  end

  private

  def valid_ip?(ip_address)
    IPAddr.new(ip_address)
    true
  rescue IPAddr::InvalidAddressError
    false
  end

  def load_logs
    return unless File.exist?(LOG_FILE)

    File.foreach(LOG_FILE) do |line|
      ip, timestamp = line.chomp.split(',', 2)

      @logs << {
        ip: ip,
        timestamp: timestamp
      }
    end
  end
end

# Main Program

logger = IPLogger.new

loop do
  puts "\n===== IP LOGGING SYSTEM ====="
  puts "1. Record IP Address"
  puts "2. Display All Logs"
  puts "3. Search IP Address"
  puts "4. Count IP Access"
  puts "5. Exit"
  print "Choose an option: "

  choice = gets.chomp

  case choice
  when '1'
    print "Enter IP Address: "
    ip = gets.chomp
    logger.record_ip(ip)

  when '2'
    logger.display_logs

  when '3'
    print "Enter IP Address to search: "
    ip = gets.chomp
    logger.search_ip(ip)

  when '4'
    print "Enter IP Address: "
    ip = gets.chomp
    logger.count_ip(ip)

  when '5'
    puts "Exiting IP Logging System..."
    break

  else
    puts "Invalid option. Try again."
    puts "Please enter a number between 1 and 5."
  end
end
