# Module 1: Data Structures & Immutability
#
# This file contains exercises to help you understand Elixir's core data structures
# and the principle of immutability.
#
# Run this file: elixir exercises/01_data_structures.exs
# Or load in IEx: iex exercises/01_data_structures.exs

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("MODULE 1: Data Structures & Immutability")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# ==============================================================================
# CONCEPT: Understanding Basic Types
# ==============================================================================
# Elixir has several basic types. Let's explore them:

IO.puts("--- Basic Types ---")

# Atoms - constants whose name is their value
atom_example = :hello
IO.puts("Atom: #{inspect(atom_example)}")

# Strings - binaries with UTF-8 encoding
string_example = "Hello, Elixir!"
IO.puts("String: #{string_example}")

# Numbers - integers and floats
integer_example = 42
float_example = 3.14
IO.puts("Integer: #{integer_example}, Float: #{float_example}")

# Booleans - actually atoms! :true and :false
boolean_example = true  # This is actually :true under the hood
IO.puts("Boolean: #{boolean_example}")

IO.puts("")

# ==============================================================================
# CONCEPT: Lists
# ==============================================================================
# Lists are linked lists - efficient for prepending, less efficient for
# accessing by index. They're created with square brackets.

IO.puts("--- Lists ---")

# Creating lists
list1 = [1, 2, 3]
list2 = ["a", "b", "c"]
IO.puts("List 1: #{inspect(list1)}")
IO.puts("List 2: #{inspect(list2)}")

# Lists can contain different types
mixed_list = [1, "two", :three, 4.0]
IO.puts("Mixed list: #{inspect(mixed_list)}")

# Prepending to a list (very efficient - O(1))
new_list = [0 | list1]
IO.puts("After prepending [0 | list1]: #{inspect(new_list)}")
IO.puts("Original list1 unchanged: #{inspect(list1)}")
IO.puts("")

# ==============================================================================
# CONCEPT: Tuples
# ==============================================================================
# Tuples are stored contiguously in memory - efficient for reading by position,
# but expensive to modify (you must create a new tuple).

IO.puts("--- Tuples ---")

# Creating tuples
tuple1 = {1, 2, 3}
tuple2 = {:ok, "success"}
IO.puts("Tuple 1: #{inspect(tuple1)}")
IO.puts("Tuple 2: #{inspect(tuple2)}")

# Common pattern: {:ok, result} or {:error, reason}
success_tuple = {:ok, "Data loaded successfully"}
error_tuple = {:error, "File not found"}
IO.puts("Success pattern: #{inspect(success_tuple)}")
IO.puts("Error pattern: #{inspect(error_tuple)}")

IO.puts("")

# ==============================================================================
# CONCEPT: Keyword Lists
# ==============================================================================
# Keyword lists are lists of 2-element tuples where the first element is an atom.
# They're commonly used for optional function parameters.

IO.puts("--- Keyword Lists ---")

# These two are equivalent:
keyword_list1 = [name: "Alice", age: 30]
keyword_list2 = [{:name, "Alice"}, {:age, 30}]
IO.puts("Keyword list: #{inspect(keyword_list1)}")
IO.puts("Equivalent: #{inspect(keyword_list2)}")
IO.puts("Same? #{inspect(keyword_list1 == keyword_list2)}")

IO.puts("")

# ==============================================================================
# CONCEPT: Maps
# ==============================================================================
# Maps are key-value stores. Keys can be any type, but atoms and strings
# are most common. Use atom keys with the %{key: value} syntax.

IO.puts("--- Maps ---")

# Map with atom keys (most common)
user = %{name: "Alice", age: 30, city: "Portland"}
IO.puts("User map: #{inspect(user)}")

# Accessing map values
IO.puts("Name: #{user.name}")
IO.puts("Age: #{Map.get(user, :age)}")
IO.puts("City: #{user[:city]}")

# Maps with string keys
user_string_keys = %{"name" => "Bob", "age" => 25}
IO.puts("Map with string keys: #{inspect(user_string_keys)}")
IO.puts("")

# ==============================================================================
# CONCEPT: Immutability - The Core Principle
# ==============================================================================
# In Elixir, data never changes. When you "modify" data, you're actually
# creating new data. The original remains unchanged.

IO.puts("--- Immutability Demonstration ---")

original_list = [1, 2, 3]
IO.puts("Original list: #{inspect(original_list)}")

# This looks like modification, but it creates a NEW list
modified_list = [0 | original_list]
IO.puts("Modified list: #{inspect(modified_list)}")
IO.puts("Original list still unchanged: #{inspect(original_list)}")
IO.puts("Same object? #{inspect(original_list == modified_list)}")

# Same with maps
original_map = %{count: 0}
IO.puts("\nOriginal map: #{inspect(original_map)}")

# This creates a NEW map - original_map is unchanged
updated_map = Map.put(original_map, :count, 1)
IO.puts("Updated map: #{inspect(updated_map)}")
IO.puts("Original map still: #{inspect(original_map)}")

# You can also use the pipe-friendly update syntax
updated_map2 = %{original_map | count: 2}
IO.puts("Updated again: #{inspect(updated_map2)}")
IO.puts("Original still: #{inspect(original_map)}")

IO.puts("")

# ==============================================================================
# EXERCISES FOR YOU
# ==============================================================================
# Now it's your turn! Try these exercises:

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("EXERCISES - Your Turn!")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# Exercise 1: Create a map representing yourself
# Create a map with :name, :age, :city, and :favorite_language
# YOUR CODE HERE:
# my_info = %{}

# Exercise 2: Create a list of your top 3 favorite foods
# YOUR CODE HERE:
# favorite_foods = []

# Exercise 3: Add a new key :email to the my_info map
# Hint: Use Map.put/3 or the %{map | key: value} syntax
# YOUR CODE HERE:
# my_info_with_email = %{}

# Exercise 4: Create a tuple representing a result
# Use the pattern {:ok, data} or {:error, reason}
# YOUR CODE HERE:
# result = {}

# Exercise 5: Understanding immutability
# Create a list [1, 2, 3], then "add" 4 to it
# Verify the original list is unchanged
# YOUR CODE HERE:
# original = []
# with_four = []
# IO.puts("Original: #{inspect(original)}")
# IO.puts("With four: #{inspect(with_four)}")

IO.puts("")
IO.puts("Uncomment the exercises above and complete them!")
IO.puts("When you're done, we'll review together.")
