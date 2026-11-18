require_relative "user"
require_relative "auth"

user = User.new("jonnel", "jonnel@gmail.com", "123456789")

auth = Auth.new

auth.login(user)