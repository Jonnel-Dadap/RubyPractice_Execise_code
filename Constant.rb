# Mga constants (nagsisimula sa malaking letter)
APP_NAME = "TaskTracker"
MAX_LOGIN_ATTEMPTS = 3
TAX_RATE = 0.12

def compute_total(subtotal)
  tax = subtotal * TAX_RATE
  subtotal + tax
end

def check_login(attempts)
  if attempts >= MAX_LOGIN_ATTEMPTS
    puts "[#{APP_NAME}] You have reached the maximum number of #{MAX_LOGIN_ATTEMPTS} login attempts."
  else
    puts "[#{APP_NAME}] You can still try (#{MAX_LOGIN_ATTEMPTS - attempts} remaining)."
  end
end

check_login(1)
check_login(3)
puts "Total with tax: #{compute_total(1000)}"