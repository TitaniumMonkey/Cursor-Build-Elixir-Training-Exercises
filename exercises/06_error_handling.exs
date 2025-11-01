# Module 6: Error Handling & Structs
#
# This module covers:
# - try/rescue/after
# - raise and error tuples
# - Structs vs maps
# - Protocols (brief intro)
#
# Run this file: elixir exercises/06_error_handling.exs
# Or load in IEx: iex exercises/06_error_handling.exs

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("MODULE 6: Error Handling & Structs")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# ==============================================================================
# CONCEPT: Error Tuples - The Elixir Way
# ==============================================================================
# In Elixir, we prefer returning {:ok, result} or {:error, reason} tuples
# rather than raising exceptions. This is called "Let it crash" philosophy.

IO.puts("--- Error Tuples ---")

defmodule SafeDivision do
  def divide(a, b) when b == 0 do
    {:error, "Cannot divide by zero"}
  end

  def divide(a, b) do
    {:ok, a / b}
  end
end

# Use pattern matching to handle results
case SafeDivision.divide(10, 2) do
  {:ok, result} -> IO.puts("Result: #{result}")
  {:error, reason} -> IO.puts("Error: #{reason}")
end

case SafeDivision.divide(10, 0) do
  {:ok, result} -> IO.puts("Result: #{result}")
  {:error, reason} -> IO.puts("Error: #{reason}")
end

IO.puts("")

# ==============================================================================
# CONCEPT: raise and Exceptions
# ==============================================================================
# Sometimes you DO want to raise exceptions (for truly exceptional cases)

IO.puts("--- Raising Exceptions ---")

defmodule UserValidator do
  def create_user(%{name: name, email: email}) when name != nil and email != nil do
    {:ok, %{name: name, email: email, id: :rand.uniform(1000)}}
  end

  def create_user(_) do
    raise ArgumentError, message: "Name and email are required"
  end
end

# Valid case
case UserValidator.create_user(%{name: "Alice", email: "alice@example.com"}) do
  {:ok, user} -> IO.puts("Created user: #{inspect(user)}")
  error -> IO.puts("Error: #{inspect(error)}")
end

# This will raise (commented so script doesn't crash)
# UserValidator.create_user(%{name: "Bob"})  # Missing email

IO.puts("")

# ==============================================================================
# CONCEPT: try/rescue/after
# ==============================================================================

IO.puts("--- try/rescue/after ---")

# try/rescue catches exceptions
result = try do
  # This will raise an error
  raise "Something went wrong"
rescue
  RuntimeError ->
    "Caught a RuntimeError"
  ArgumentError ->
    "Caught an ArgumentError"
  e ->
    "Caught error: #{Exception.message(e)}"
after
  # after block always runs (cleanup code)
  IO.puts("Cleanup: This always runs")
end

IO.puts("Try result: #{result}")

# try/catch for non-local returns (less common)
result2 = try do
  throw(:my_error)
catch
  :throw, :my_error -> "Caught thrown value"
  :exit, reason -> "Caught exit: #{inspect(reason)}"
end

IO.puts("Catch result: #{result2}")

IO.puts("")

# ==============================================================================
# CONCEPT: Structs
# ==============================================================================
# Structs are maps with guaranteed keys and default values.
# They're defined in modules and enforce structure.

IO.puts("--- Structs ---")

defmodule User do
  defstruct [:name, :email, age: 0]  # age has default value

  # You can add functions to the struct's module
  def full_info(%User{} = user) do
    "#{user.name} (#{user.email}) - Age: #{user.age}"
  end

  def is_adult?(%User{age: age}) when age >= 18, do: true
  def is_adult?(%User{}), do: false
end

# Create a struct
user1 = %User{name: "Alice", email: "alice@example.com", age: 30}
IO.puts("User 1: #{inspect(user1)}")
IO.puts("Full info: #{User.full_info(user1)}")
IO.puts("Is adult? #{User.is_adult?(user1)}")

# Default values
user2 = %User{name: "Bob", email: "bob@example.com"}  # age defaults to 0
IO.puts("User 2: #{inspect(user2)}")
IO.puts("Is adult? #{User.is_adult?(user2)}")

# Structs are just maps with a __struct__ key
IO.puts("Is it a map? #{is_map(user1)}")
IO.puts("Struct type: #{user1.__struct__}")

# Pattern matching with structs
defmodule UserHandler do
  def greet(%User{name: name, age: age}) when age >= 18 do
    "Hello, #{name}! Welcome, adult."
  end

  def greet(%User{name: name}) do
    "Hello, #{name}!"
  end
end

IO.puts(UserHandler.greet(user1))
IO.puts(UserHandler.greet(user2))

IO.puts("")

# ==============================================================================
# CONCEPT: Structs vs Maps
# ==============================================================================

IO.puts("--- Structs vs Maps ---")

# Map (flexible, no structure enforced)
user_map = %{name: "Alice", email: "alice@example.com", age: 30}
IO.puts("Map: #{inspect(user_map)}")

# Struct (enforced structure, module-based)
user_struct = %User{name: "Alice", email: "alice@example.com", age: 30}
IO.puts("Struct: #{inspect(user_struct)}")

# When to use maps:
# - Dynamic data (keys can vary)
# - Configuration
# - Quick data containers

# When to use structs:
# - Domain models (User, Product, etc.)
# - When you need type safety
# - When you want functions attached to the data type

IO.puts("")

# ==============================================================================
# CONCEPT: Protocols (Brief Intro)
# ==============================================================================
# Protocols let you define behavior that can be implemented by different types.
# Similar to interfaces in other languages.

IO.puts("--- Protocols ---")

defprotocol Displayable do
  def display(data)
end

# Implement for User struct
defimpl Displayable, for: User do
  def display(%User{name: name, email: email}) do
    "#{name} <#{email}>"
  end
end

# Implement for Map
defimpl Displayable, for: Map do
  def display(map) do
    inspect(map)
  end
end

# Now we can use Displayable.display on both!
IO.puts("User display: #{Displayable.display(user1)}")
IO.puts("Map display: #{Displayable.display(user_map)}")

IO.puts("")
IO.puts("Protocols enable polymorphism - same interface, different implementations.")

IO.puts("")

# ==============================================================================
# CONCEPT: Real-World Error Handling Pattern
# ==============================================================================

IO.puts("--- Real-World Error Pattern ---")

defmodule FileProcessor do
  # Simulate file operations
  def read_file(filename) do
    # Simulate: file exists
    if filename == "valid.txt" do
      {:ok, "File contents here"}
    else
      {:error, :not_found}
    end
  end

  def process_file(filename) do
    with {:ok, contents} <- read_file(filename),
         {:ok, processed} <- parse_contents(contents),
         {:ok, validated} <- validate_data(processed) do
      {:ok, validated}
    else
      {:error, :not_found} -> {:error, "File not found"}
      {:error, :invalid} -> {:error, "Invalid format"}
      error -> error
    end
  end

  defp parse_contents(contents) do
    if String.length(contents) > 0 do
      {:ok, String.upcase(contents)}
    else
      {:error, :invalid}
    end
  end

  defp validate_data(data) do
    if String.length(data) < 100 do
      {:ok, data}
    else
      {:error, :too_large}
    end
  end
end

# Using 'with' for happy path
case FileProcessor.process_file("valid.txt") do
  {:ok, result} -> IO.puts("Success: #{result}")
  {:error, reason} -> IO.puts("Error: #{reason}")
end

IO.puts("")
IO.puts("'with' is great for chaining operations that can fail.")

IO.puts("")

# ==============================================================================
# EXERCISES FOR YOU
# ==============================================================================

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("EXERCISES - Your Turn!")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# Exercise 1: Create a SafeMath module
# Write functions that return {:ok, result} or {:error, reason}:
#   - add(a, b)
#   - subtract(a, b)
#   - divide(a, b) - error if b == 0
#   - multiply(a, b)
# YOUR CODE HERE:
# defmodule SafeMath do
#   # Your functions here
# end

# Exercise 2: Use try/rescue
# Write code that:
#   - Tries to divide by zero
#   - Catches the ArithmeticError
#   - Returns {:error, "Division error"} instead
# YOUR CODE HERE:
# def safe_divide(a, b) do
#   try do
#     # Your code
#   rescue
#     # Your error handling
#   end
# end

# Exercise 3: Create a Book struct
# Create a Book struct with fields: title, author, pages, isbn
# Add a function that returns a formatted string
# YOUR CODE HERE:
# defmodule Book do
#   defstruct [:title, :author, :pages, :isbn]
#
#   def formatted(%Book{} = book) do
#     # Return a formatted string like "Title by Author (ISBN)"
#   end
# end

# Exercise 4: Pattern match on error tuples
# Write a function that takes a list of division operations
# and returns only the successful results
# YOUR CODE HERE:
# defmodule MathResults do
#   def successful_results(operations) do
#     # operations is a list like [SafeMath.divide(10, 2), SafeMath.divide(5, 0), ...]
#     # Return list of only {:ok, result} values, extracting the result
#   end
# end

# Exercise 5: Use 'with' for error handling
# Write a function that:
#   1. Reads a "file" (simulated)
#   2. Parses it (simulated)
#   3. Validates it (simulated)
#   4. Returns {:ok, result} or {:error, reason}
# YOUR CODE HERE:
# defmodule DataProcessor do
#   def process(filename) do
#     with {:ok, contents} <- read(filename),
#          {:ok, parsed} <- parse(contents),
#          {:ok, validated} <- validate(parsed) do
#       {:ok, validated}
#     end
#   end
#
#   defp read(filename), do: {:ok, "simulated contents"}
#   defp parse(contents), do: {:ok, contents}
#   defp validate(data), do: {:ok, data}
# end

# Exercise 6: Struct updates
# Create a User struct, then update it:
#   - Start with %User{name: "Alice", age: 25}
#   - Update age to 26
#   - Add email field
# YOUR CODE HERE:
# user = %User{name: "Alice", age: 25}
# updated_user = # Your updates here

IO.puts("")
IO.puts("Uncomment and complete the exercises above!")
IO.puts("We'll review your solutions together.")
