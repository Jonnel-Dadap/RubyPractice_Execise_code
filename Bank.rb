
# frozen_string_literal: true

class BankAccount
  attr_reader :account_holder, :account_number, :balance

  def initialize(account_holder, account_number, initial_balance = 0)
    @account_holder = account_holder
    @account_number = account_number
    @balance = initial_balance
    @transactions = []
  end

  def deposit(amount)
    if amount <= 0
      puts "Invalid deposit amount, must be a positive value."
      return
    end

    @balance += amount
    @transactions << {
      type: "Deposit",
      amount: amount,
      balance: @balance
    }

    puts "Successfully deposited PHP #{amount}."
  end

  def withdraw(amount)
    if amount <= 0
      puts "Invalid withdrawal amount."
      return
    end

    if amount > @balance
      puts "Insufficient balance."
      return
    end

    @balance -= amount
    @transactions << {
      type: "Withdrawal",
      amount: amount,
      balance: @balance
    }

    puts "Successfully withdrew PHP #{amount}."
  end

  def transfer(amount, recipient)
    if amount <= 0
      puts "Invalid transfer amount."
      return
    end

    if amount > @balance
      puts "Insufficient balance for transfer."
      return
    end

    @balance -= amount
    recipient.receive_transfer(amount)

    @transactions << {
      type: "Transfer",
      amount: amount,
      recipient: recipient.account_holder,
      balance: @balance
    }

    puts "Successfully transferred PHP #{amount} to #{recipient.account_holder}."
  end

  def receive_transfer(amount)
    @balance += amount
  end

  def transaction_history
    puts "\n===== TRANSACTION HISTORY ====="

    if @transactions.empty?
      puts "No transactions available."
      return
    end

    @transactions.each_with_index do |transaction, index|
      puts "\nTransaction ##{index + 1}"
      puts "Type: #{transaction[:type]}"
      puts "Amount: PHP #{transaction[:amount]}"
      puts "Balance: PHP #{transaction[:balance]}"

      if transaction[:recipient]
        puts "Recipient: #{transaction[:recipient]}"
      end
    end
  end

  def account_info
    puts "\n===== ACCOUNT INFORMATION ====="
    puts "Account Holder: #{@account_holder}"
    puts "Account Number: #{@account_number}"
    puts "Current Balance: PHP #{@balance}"
  end
end

# Create bank accounts
account1 = BankAccount.new("Jonnel", "100001", 10_000)
account2 = BankAccount.new("Mark", "100002", 5_000)

# Perform transactions
account1.deposit(2_000)
account1.withdraw(1_500)
account1.transfer(3_000, account2)

# Display account information
account1.account_info
account2.account_info

# Display transaction history
account1.transaction_history
