class User
  attr_accessor :email, :age

  @@users = []

  def initialize(email, age)
    @email = email
    @age = age
    @@users << self
  end

  def self.all
    @@users
  end

  def self.find_by_email(email)
    @@users.each do |user|
      return user if user.email == email
    end
    nil
  end
end