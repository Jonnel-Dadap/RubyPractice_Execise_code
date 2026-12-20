
# frozen_string_literal: true

# Hardcoded data (sorted)
numbers = [
  5, 10, 15, 20, 25, 30, 35, 40, 45, 50,
  55, 60, 65, 68, 70, 75, 80, 85, 90, 95, 100
]

target = -1

low = 0
high = numbers.length - 1
attempts = 0

puts "=== BINARY SEARCH ==="
puts "Find the target number from the dataset."
puts "Target: #{target}"
puts "Data: #{numbers.join(', ')}"
puts

while low <= high
  attempts += 1

  mid = (low + high) / 2
  guess = numbers[mid]

  puts "Attempt ##{attempts}"
  puts "Checking index: #{mid}"
  puts "Current value: #{guess}"

  if guess == target
    puts "Found! Target is #{guess}."
    break
  elsif guess < target
    puts "Higher! Searching the right half."
    low = mid + 1
  elsif
    puts "Lower! Searching the left half."
    high = mid - 1
  else
    puts "Target not found in the dataset."
    break
  end

  puts
end

puts "Total attempts: #{attempts}"
