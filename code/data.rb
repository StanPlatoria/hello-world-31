# To run this code, be sure your current working directory
# is the same as where this file is located and then run:
# ruby data.rb

# In Ruby, there are different *types* of data:

# - Numbers
puts "Numbers:"
puts 42
puts 3.14
puts 100

# - Perform simple math with numbers
puts "\nMath operations:"
puts 5 + 3
puts 10 - 4
puts 6 * 7
puts 20 / 4
puts 2 ** 8

# - Strings
puts "\nStrings:"
puts "Hello"
puts "Ruby"
puts "ENTR-451"

# - Combine strings together
puts "\nCombining strings:"
puts "Hello" + " " + "World"
puts "Ruby " + "is " + "awesome"

# - Variables
puts "\nVariables:"
name = "Alice"
age = 25
course = "ENTR-451"
puts name
puts age
puts course

# - Combine strings and variables
puts "\nCombining strings and variables:"
puts "My name is " + name
puts "I am " + age.to_s + " years old"
puts "I am taking " + course
puts "#{name} is #{age} years old and taking #{course}"
