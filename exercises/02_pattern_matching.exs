# Module 2: Pattern Matching Mastery
#
# Pattern matching is Elixir's superpower. It's used for:
# - Assignment
# - Control flow
# - Data extraction
# - Function definition
#
# Run this file: elixir exercises/02_pattern_matching.exs
# Or load in IEx: iex exercises/02_pattern_matching.exs

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("MODULE 2: Pattern Matching Mastery")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# ==============================================================================
# CONCEPT: Pattern Matching Basics
# ==============================================================================
# The = operator isn't assignment - it's pattern matching!

IO.puts("--- Basic Pattern Matching ---")

# Simple matching (looks like assignment)
x = 5
IO.puts("x = 5, x is: #{x}")

# Matching with tuples
{status, message} = {:ok, "Success!"}
IO.puts("Status: #{status}, Message: #{message}")

# Matching with lists
[a, b, c] = [1, 2, 3]
IO.puts("a=#{a}, b=#{b}, c=#{c}")

# What happens if patterns don't match?
# Try this (commented out so it doesn't crash):
# {x, y} = [1, 2]  # This will raise a MatchError!

IO.puts("")

# ==============================================================================
# CONCEPT: Matching Maps
# ==============================================================================
IO.puts("--- Matching Maps ---")

user = %{name: "Alice", age: 30, city: "Portland"}

# Extract specific values (ignores other keys)
%{name: name, age: age} = user
IO.puts("Extracted name: #{name}, age: #{age}")

# You can match on specific values too
%{name: "Alice"} = user  # This matches!
IO.puts("Successfully matched user named Alice")

# Matching with a specific value
case user do
  %{age: age} when age >= 18 -> IO.puts("User is an adult")
  %{age: _age} -> IO.puts("User is a minor")
end

IO.puts("")

# ==============================================================================
# CONCEPT: Ignoring Values with Underscore
# ==============================================================================
IO.puts("--- Ignoring Values ---")

# Use _ to ignore values you don't care about
{first, _middle, last} = {"John", "Middle", "Doe"}
IO.puts("First: #{first}, Last: #{last}")

# Ignore the entire rest of a list
[head | _tail] = [1, 2, 3, 4, 5]
IO.puts("Head: #{head}")

IO.puts("")

# ==============================================================================
# CONCEPT: The Pin Operator (^)
# ==============================================================================
IO.puts("--- The Pin Operator ---")

# Without pin operator - this REASSIGNS x
x = 5
x = 10  # x is now 10
IO.puts("x after reassignment: #{x}")

# With pin operator - this MATCHES on existing value
y = 5
^y = 5  # Matches! y is still 5
IO.puts("y after pin match: #{y}")

# This would raise a MatchError:
# ^y = 10  # Can't match 5 with 10!

IO.puts("")

# ==============================================================================
# CONCEPT: Pattern Matching in Function Heads
# ==============================================================================
# This is where pattern matching gets powerful - we can write multiple
# function definitions that match different patterns.

IO.puts("--- Pattern Matching in Functions ---")

# We'll create a simple module to demonstrate
defmodule PatternDemo do
  # Function that matches on {:ok, data}
  def handle_result({:ok, data}) do
    "Success: #{data}"
  end

  # Function that matches on {:error, reason}
  def handle_result({:error, reason}) do
    "Error: #{reason}"
  end

  # Function that matches on a list with at least one element
  def get_first([head | _tail]) do
    head
  end

  # Function that matches on empty list
  def get_first([]) do
    nil
  end

  # Match on map with specific age
  def greet(%{name: name, age: age}) when age >= 18 do
    "Hello, #{name}! Welcome, adult."
  end

  def greet(%{name: name}) do
    "Hello, #{name}!"
  end
end

# Try the functions
IO.puts(PatternDemo.handle_result({:ok, "File loaded"}))
IO.puts(PatternDemo.handle_result({:error, "Not found"}))
IO.puts("First element: #{PatternDemo.get_first([10, 20, 30])}")
IO.puts("Empty list: #{inspect(PatternDemo.get_first([]))}")
IO.puts(PatternDemo.greet(%{name: "Alice", age: 30}))
IO.puts(PatternDemo.greet(%{name: "Bob"}))
IO.puts("")

# ==============================================================================
# CONCEPT: Guards
# ==============================================================================
# Guards let you add conditions to pattern matching

IO.puts("--- Guards ---")

defmodule GuardDemo do
  # Guard checking if number is positive
  def classify(number) when number > 0 do
    "Positive"
  end

  def classify(number) when number < 0 do
    "Negative"
  end

  def classify(0) do
    "Zero"
  end

  # Guard with multiple conditions
  def is_adult?(%{age: age}) when age >= 18 and is_integer(age) do
    true
  end

  def is_adult?(_) do
    false
  end
end

IO.puts("5 is: #{GuardDemo.classify(5)}")
IO.puts("-3 is: #{GuardDemo.classify(-3)}")
IO.puts("0 is: #{GuardDemo.classify(0)}")
IO.puts("Is 25-year-old an adult? #{GuardDemo.is_adult?(%{age: 25})}")
IO.puts("")

# ==============================================================================
# EXERCISES FOR YOU
# ==============================================================================

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("EXERCISES - Your Turn!")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# Exercise 1: Extract values from a tuple
# Given: result = {:ok, "data", 42}
# Extract the string and number into variables
# YOUR CODE HERE:
# result = {:ok, "data", 42}

# Exercise 2: Pattern match on a list
# Extract the first two elements from [10, 20, 30, 40]
# YOUR CODE HERE:
# [first, second | rest] = [10, 20, 30, 40]

# Exercise 3: Match on a map
# Given: user = %{name: "Bob", email: "bob@example.com", age: 25}
# Extract name and email (ignore age)
# YOUR CODE HERE:
# user = %{name: "Bob", email: "bob@example.com", age: 25}

# Exercise 4: Create a function using pattern matching
# Write a function `status_code` that:
#   - Returns "Success" for {:ok, _}
#   - Returns "Error: <reason>" for {:error, reason}
#   - Returns "Unknown" for anything else
# YOUR CODE HERE:
# defmodule StatusChecker do
#   # Your function here
# end

# Exercise 5: Use the pin operator
# Set x = 100, then use ^x to match it (should work)
# Then try to match it with 200 (should raise error - wrap in try/rescue)
# YOUR CODE HERE:
# x = 100
# ^x = 100  # Should work

# Exercise 6: Pattern match in a case statement
# Use case to match on a map's :status key:
#   - :active -> "User is active"
#   - :inactive -> "User is inactive"
#   - anything else -> "Unknown status"
# YOUR CODE HERE:
# user_status = %{status: :active, name: "Alice"}
# case user_status do
#   # Your patterns here
# end

IO.puts("")
IO.puts("Uncomment and complete the exercises above!")
IO.puts("We'll review your solutions together.")
