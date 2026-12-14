class Auth
  def login(user)
    puts "======= LOGIN =========="

    print "email: "
    email = gets.chomp

    print "Password: "
    password = gets.chomp
    
 if email.empty? || password.empty?
  puts "\nNeed fill all fields"
    elsif user.email == email && user.authenticate?(password)
      puts"\nLogin succesful! Welcome, #{user.username}."
    else
      puts"\nInvalid email or password."
    end``
  end
end
