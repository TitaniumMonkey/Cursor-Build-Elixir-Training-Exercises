# Module 3: Functions & Modules
#
# Functions are the building blocks of Elixir. This module covers:
# - Named vs anonymous functions
# - Function clauses and multi-clause functions
# - Function capture
# - Module organization
#
# Run this file: elixir exercises/03_functions.exs
# Or load in IEx: iex exercises/03_functions.exs

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("MODULE 3: Functions & Modules")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# ==============================================================================
# CONCEPT: Anonymous Functions
# ==============================================================================

IO.puts("--- Anonymous Functions ---")

# Basic anonymous function
add = fn a, b -> a + b end
IO.puts("5 + 3 = #{add.(5, 3)}")

# Shorthand syntax
multiply = &(&1 * &2)  # &1 is first arg, &2 is second arg
IO.puts("4 * 7 = #{multiply.(4, 7)}")

# Function that takes one argument
double = fn x -> x * 2 end
# Or: double = &(&1 * 2)
IO.puts("Double 10: #{double.(10)}")

# Functions can be passed to other functions
numbers = [1, 2, 3, 4]
doubled = Enum.map(numbers, double)
IO.puts("Doubled list: #{inspect(doubled)}")

IO.puts("")

# ==============================================================================
# CONCEPT: Named Functions in Modules
# ==============================================================================

IO.puts("--- Named Functions ---")

defmodule Math do
  # Public function (can be called from outside)
  def add(a, b) do
    a + b
  end

  # Private function (only called within this module)
  defp multiply(a, b) do
    a * b
  end

  # Public function using private function
  def square(x) do
    multiply(x, x)  # Calls private function
  end

  # Function with default arguments
  def greet(name, greeting \\ "Hello") do
    "#{greeting}, #{name}!"
  end

  # Multiple function clauses (pattern matching!)
  def factorial(0), do: 1
  def factorial(n) when n > 0 do
    n * factorial(n - 1)
  end
end

IO.puts("Math.add(5, 3) = #{Math.add(5, 3)}")
IO.puts("Math.square(6) = #{Math.square(6)}")
IO.puts("Math.greet(\"Alice\") = #{Math.greet("Alice")}")
IO.puts("Math.greet(\"Bob\", \"Hi\") = #{Math.greet("Bob", "Hi")}")
IO.puts("Math.factorial(5) = #{Math.factorial(5)}")

IO.puts("")

# ==============================================================================
# CONCEPT: Multi-Clause Functions
# ==============================================================================
# Elixir will try each function clause in order until one matches

IO.puts("--- Multi-Clause Functions ---")

defmodule Calculator do
  # Handle different tuple patterns
  def calculate({:add, a, b}), do: a + b
  def calculate({:subtract, a, b}), do: a - b
  def calculate({:multiply, a, b}), do: a * b
  def calculate({:divide, _a, 0}), do: {:error, "Cannot divide by zero"}
  def calculate({:divide, a, b}), do: a / b
  def calculate(_), do: {:error, "Unknown operation"}
end

IO.puts("Add: #{Calculator.calculate({:add, 10, 5})}")
IO.puts("Subtract: #{Calculator.calculate({:subtract, 10, 5})}")
IO.puts("Divide by zero: #{inspect(Calculator.calculate({:divide, 10, 0}))}")
IO.puts("Unknown: #{inspect(Calculator.calculate({:unknown, 1, 2}))}")

IO.puts("")

# ==============================================================================
# CONCEPT: Function Capture
# ==============================================================================
# Function capture (&) lets you convert named functions into function values
# that can be passed around

IO.puts("--- Function Capture ---")

# Instead of: Enum.map([1, 2, 3], fn x -> String.to_integer(x) end)
# We can use: Enum.map(["1", "2", "3"], &String.to_integer/1)

# The /1 means "arity 1" (takes 1 argument)
numbers_as_strings = ["1", "2", "3"]
numbers = Enum.map(numbers_as_strings, &String.to_integer/1)
IO.puts("Converted strings to integers: #{inspect(numbers)}")

# Capturing with arguments
add_ten = &Math.add(&1, 10)
IO.puts("5 + 10 (using capture): #{add_ten.(5)}")

# You can also capture module functions
double_captured = &Math.square/1
IO.puts("Square of 4 (captured): #{double_captured.(4)}")

IO.puts("")

# ==============================================================================
# CONCEPT: Pipes and Functions
# ==============================================================================
# The pipe operator (|>) makes function composition readable

IO.puts("--- The Pipe Operator ---")

# Without pipe (nested, hard to read)
result1 = String.upcase(String.trim("  hello world  "))
IO.puts("Without pipe: #{result1}")

# With pipe (reads top to bottom)
result2 = "  hello world  " |> String.trim() |> String.upcase()
IO.puts("With pipe: #{result2}")

# Pipes work great with Enum functions
result3 = [1, 2, 3, 4, 5]
  |> Enum.filter(&(&1 > 2))
  |> Enum.map(&(&1 * 2))
  |> Enum.sum()
IO.puts("Piped operations result: #{result3}")

IO.puts("")

# ==============================================================================
# CONCEPT: Documentation
# ==============================================================================

IO.puts("--- Module Documentation ---")

defmodule DocumentedModule do
  @moduledoc """
  This module demonstrates documentation in Elixir.
  Use @moduledoc for module-level docs.
  """

  @doc """
  Adds two numbers together.

  ## Examples

      iex> DocumentedModule.add(2, 3)
      5

  """
  def add(a, b) do
    a + b
  end

  @doc """
  Calculates the area of a rectangle.

  Takes length and width, returns area.
  """
  def area(length, width) do
    length * width
  end
end

IO.puts("Documented module created!")
IO.puts("Run `h DocumentedModule.add` in IEx to see the docs")

IO.puts("")

# ==============================================================================
# EXERCISES FOR YOU
# ==============================================================================

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("EXERCISES - Your Turn!")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# Exercise 1: Create an anonymous function
# Write a function that takes a string and returns its length
# YOUR CODE HERE:
# string_length = fn str -> # Your code

# Exercise 2: Create a module with named functions
# Create a StringUtils module with:
#   - A function `reverse/1` that reverses a string
#   - A function `capitalize_words/1` that capitalizes each word
# YOUR CODE HERE:
# defmodule StringUtils do
#   # Your functions here
# end

# Exercise 3: Multi-clause function
# Create a function `describe/1` that:
#   - Returns "positive" for numbers > 0
#   - Returns "negative" for numbers < 0
#   - Returns "zero" for 0
# YOUR CODE HERE:
# defmodule NumberDescriber do
#   # Your function here
# end

# Exercise 4: Use function capture
# Given the list ["1", "2", "3"], convert to integers using function capture
# YOUR CODE HERE:
# string_numbers = ["1", "2", "3"]
# integer_numbers = # Use Enum.map with function capture

# Exercise 5: Pipe operations
# Start with the string "  hello world  "
# Use pipes to: trim, upcase, then reverse the string
# YOUR CODE HERE:
# piped_result = "  hello world  "
#   |> # Your operations here

# Exercise 6: Create a module with public and private functions
# Create a Temperature module with:
#   - Public: `fahrenheit_to_celsius/1`
#   - Public: `celsius_to_fahrenheit/1`
#   - Private: `round_to_one_decimal/1` (used by both public functions)
# Formula: F = (C * 9/5) + 32, C = (F - 32) * 5/9
# YOUR CODE HERE:
# defmodule Temperature do
#   # Public functions

#   # Private function
# end

IO.puts("")
IO.puts("Uncomment and complete the exercises above!")
IO.puts("We'll review your solutions together.")
