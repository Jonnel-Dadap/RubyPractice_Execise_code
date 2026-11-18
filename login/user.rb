class User
 attr_reader :email, :username
 
  def initialize(username, email, password)
    @username = username
    @email = email
    @password = password 
  end

  def authenticate?(password)
    @password = password

  end
end
