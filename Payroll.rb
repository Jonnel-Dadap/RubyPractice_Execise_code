
# frozen_string_literal: true

class Employee
  attr_reader :name, :position, :basic_salary, :overtime_hours

  def initialize(name, position, basic_salary, overtime_hours)
    @name = name
    @position = position
    @basic_salary = basic_salary
    @overtime_hours = overtime_hours
  end

  def calculate_overtime
    hourly_rate = basic_salary / 22 / 8
    overtime_rate = hourly_rate * 1.25

    overtime_hours * overtime_rate
  end

  def calculate_deductions
    sss = basic_salary * 0.045
    philhealth = basic_salary * 0.025
    pag_ibig = 200

    {
      sss: sss,
      philhealth: philhealth,
      pag_ibig: pag_ibig
    }
  end

  def calculate_gross_salary
    basic_salary + calculate_overtime
  end

  def calculate_net_salary
    deductions = calculate_deductions.values.sum

    calculate_gross_salary - deductions
  end

  def display_payroll
    deductions = calculate_deductions

    puts "\n========== PAYROLL SUMMARY =========="
    puts "Employee: #{name}"
    puts "Position: #{position}"
    puts "Basic Salary: PHP #{format('%.2f', basic_salary)}"
    puts "Overtime Hours: #{overtime_hours}"
    puts "Overtime Pay: PHP #{format('%.2f', calculate_overtime)}"

    puts "\n---------- DEDUCTIONS ----------"

    deductions.each do |type, amount|
      puts "#{type.to_s.capitalize}: PHP #{format('%.2f', amount)}"
    end

    puts "\nGross Salary: PHP #{format('%.2f', calculate_gross_salary)}"
    puts "Net Salary: PHP #{format('%.2f', calculate_net_salary)}"
    puts "====================================="
  end
end

# Create employees
employees = [
  Employee.new("Jonnel", "Developer", 25_000, 10),
  Employee.new("Mark", "Manager", 40_000, 5),
  Employee.new("John", "HR Staff", 20_000, 0)
]

# Process payroll
employees.each do |employee|
  employee.display_payroll
end
