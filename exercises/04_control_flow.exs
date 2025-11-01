# Module 4: Control Flow & Enumeration
#
# This module covers:
# - if, unless, cond, case
# - Comprehensions
# - Enum module
# - Recursion and tail recursion
#
# Run this file: elixir exercises/04_control_flow.exs
# Or load in IEx: iex exercises/04_control_flow.exs

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("MODULE 4: Control Flow & Enumeration")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# ==============================================================================
# CONCEPT: if and unless
# ==============================================================================

IO.puts("--- if and unless ---")

# if - runs code when condition is truthy
x = 5
if x > 0 do
  IO.puts("#{x} is positive")
else
  IO.puts("#{x} is not positive")
end

# unless - runs code when condition is falsy
unless x < 0 do
  IO.puts("#{x} is not negative")
end

# if/unless return values (like ternary operators)
result = if x > 0, do: "positive", else: "non-positive"
IO.puts("Result: #{result}")

IO.puts("")

# ==============================================================================
# CONCEPT: cond
# ==============================================================================
# cond is like if/else if/else - checks multiple conditions

IO.puts("--- cond ---")

score = 85
grade = cond do
  score >= 90 -> "A"
  score >= 80 -> "B"
  score >= 70 -> "C"
  score >= 60 -> "D"
  true -> "F"  # Default case (true always matches)
end
IO.puts("Score #{score} = Grade #{grade}")

# Always include a true clause or you'll get an error!
IO.puts("")

# ==============================================================================
# CONCEPT: case
# ==============================================================================
# case pattern matches on a value (very powerful!)

IO.puts("--- case ---")

response = {:ok, "Success"}

result = case response do
  {:ok, data} -> "Got data: #{data}"
  {:error, reason} -> "Error occurred: #{reason}"
  {:timeout} -> "Operation timed out"
  _ -> "Unknown response"  # Catch-all
end
IO.puts(result)

# case with guards
number = 15
description = case number do
  n when n < 0 -> "Negative"
  n when n == 0 -> "Zero"
  n when n > 0 and n < 10 -> "Single digit positive"
  n when n >= 10 -> "Double digit or more"
end
IO.puts("#{number} is: #{description}")

IO.puts("")

# ==============================================================================
# CONCEPT: Comprehensions
# ==============================================================================
# Comprehensions are like list comprehensions in Python or map/filter combined

IO.puts("--- Comprehensions ---")

# Basic comprehension
squares = for x <- 1..5, do: x * x
IO.puts("Squares: #{inspect(squares)}")

# With filter (when clause)
evens = for x <- 1..10, rem(x, 2) == 0, do: x
IO.puts("Even numbers: #{inspect(evens)}")

# Multiple generators (like nested loops)
pairs = for x <- 1..3, y <- 1..2, do: {x, y}
IO.puts("Pairs: #{inspect(pairs)}")

# Comprehensions work with any enumerable
list = [1, 2, 3, 4]
doubled = for x <- list, do: x * 2
IO.puts("Doubled: #{inspect(doubled)}")

IO.puts("")

# ==============================================================================
# CONCEPT: Enum Module
# ==============================================================================
# Enum is the workhorse for working with collections

IO.puts("--- Enum Module ---")

numbers = [1, 2, 3, 4, 5]

# map - transform each element
doubled = Enum.map(numbers, fn x -> x * 2 end)
IO.puts("Map (double): #{inspect(doubled)}")

# filter - keep only matching elements
evens = Enum.filter(numbers, fn x -> rem(x, 2) == 0 end)
IO.puts("Filter (evens): #{inspect(evens)}")

# reduce - accumulate a value
sum = Enum.reduce(numbers, 0, fn x, acc -> x + acc end)
IO.puts("Reduce (sum): #{sum}")

# sum (specialized reduce)
total = Enum.sum(numbers)
IO.puts("Sum: #{total}")

# find - find first matching element
found = Enum.find(numbers, fn x -> x > 3 end)
IO.puts("Find (>3): #{inspect(found)}")

# all? - check if all elements match
all_positive = Enum.all?(numbers, fn x -> x > 0 end)
IO.puts("All positive? #{all_positive}")

# any? - check if any element matches
has_evens = Enum.any?(numbers, fn x -> rem(x, 2) == 0 end)
IO.puts("Has evens? #{has_evens}")

# chunk_by - group consecutive elements
chunked = Enum.chunk_by([1, 1, 2, 2, 3, 1, 1], fn x -> x end)
IO.puts("Chunked: #{inspect(chunked)}")

IO.puts("")

# ==============================================================================
# CONCEPT: Recursion
# ==============================================================================

IO.puts("--- Recursion ---")

defmodule RecursionDemo do
  # Sum all numbers in a list
  def sum([]), do: 0  # Base case
  def sum([head | tail]) do
    head + sum(tail)  # Recursive case
  end

  # Count elements in a list
  def count([]), do: 0
  def count([_head | tail]), do: 1 + count(tail)

  # Find maximum in a list
  def max([]), do: nil
  def max([head]), do: head
  def max([head | tail]) do
    tail_max = max(tail)
    if head > tail_max, do: head, else: tail_max
  end
end

test_list = [3, 1, 4, 1, 5, 9, 2, 6]
IO.puts("List: #{inspect(test_list)}")
IO.puts("Sum: #{RecursionDemo.sum(test_list)}")
IO.puts("Count: #{RecursionDemo.count(test_list)}")
IO.puts("Max: #{RecursionDemo.max(test_list)}")

IO.puts("")

# ==============================================================================
# CONCEPT: Tail Recursion
# ==============================================================================
# Tail recursion is when the recursive call is the LAST thing that happens.
# This allows the compiler to optimize it (no stack overflow risk)

IO.puts("--- Tail Recursion ---")

defmodule TailRecursionDemo do
  # NOT tail recursive (does addition AFTER recursion)
  def sum_not_tail([], acc), do: acc
  def sum_not_tail([head | tail], acc) do
    head + sum_not_tail(tail, acc)  # Addition happens after return
  end

  # Tail recursive (recursive call is the last thing)
  def sum_tail([], acc), do: acc
  def sum_tail([head | tail], acc) do
    sum_tail(tail, acc + head)  # Recursive call is last operation
  end

  # Helper function to start with 0
  def sum(list), do: sum_tail(list, 0)

  # Another tail recursive example - reverse a list
  def reverse_tail([], acc), do: acc
  def reverse_tail([head | tail], acc) do
    reverse_tail(tail, [head | acc])
  end

  def reverse(list), do: reverse_tail(list, [])
end

test_numbers = [1, 2, 3, 4, 5]
IO.puts("List: #{inspect(test_numbers)}")
IO.puts("Sum (tail recursive): #{TailRecursionDemo.sum(test_numbers)}")
IO.puts("Reverse: #{inspect(TailRecursionDemo.reverse(test_numbers))}")

IO.puts("")

# ==============================================================================
# CONCEPT: Recursion vs Enum
# ==============================================================================

IO.puts("--- When to Use Recursion vs Enum ---")

# Enum is usually preferred - it's readable and handles edge cases
numbers = [1, 2, 3, 4, 5]

# Enum approach (usually better)
sum_with_enum = Enum.sum(numbers)

# Recursion approach (more control, sometimes needed)
sum_with_recursion = TailRecursionDemo.sum(numbers)

IO.puts("Sum with Enum: #{sum_with_enum}")
IO.puts("Sum with recursion: #{sum_with_recursion}")
IO.puts("")
IO.puts("Use Enum when possible - it's clearer and tested.")
IO.puts("Use recursion when you need custom logic Enum doesn't provide.")

IO.puts("")

# ==============================================================================
# EXERCISES FOR YOU
# ==============================================================================

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("EXERCISES - Your Turn!")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# Exercise 1: Use case to handle different tuple patterns
# Write a case statement that handles:
#   {:ok, data} -> print "Success: data"
#   {:error, reason} -> print "Error: reason"
#   anything else -> print "Unknown"
# YOUR CODE HERE:
# response = {:ok, "File loaded"}
# case response do
#   # Your patterns here
# end

# Exercise 2: Use Enum to transform data
# Given [1, 2, 3, 4, 5], use Enum to:
#   - Filter for numbers > 2
#   - Map to multiply by 3
#   - Sum the result
# YOUR CODE HERE:
# numbers = [1, 2, 3, 4, 5]
# result = numbers
#   |> Enum.filter(fn x -> # Your filter
#   |> Enum.map(fn x -> # Your map
#   |> Enum.sum()

# Exercise 3: Write a recursive function
# Write a function `length/1` that recursively counts list elements
# YOUR CODE HERE:
# defmodule ListUtils do
#   def length(list) do
#     # Your recursive function
#   end
# end

# Exercise 4: Write a tail recursive function
# Write a tail recursive function to find the minimum in a list
# YOUR CODE HERE:
# defmodule MinFinder do
#   def min([head | tail]) do
#     min_tail(tail, head)  # Start with first element as min
#   end
#
#   defp min_tail([], current_min), do: current_min
#   defp min_tail([head | tail], current_min) do
#     # Your tail recursive logic
#   end
# end

# Exercise 5: Use cond for multiple conditions
# Write a cond that classifies a person's age:
#   >= 65 -> "Senior"
#   >= 18 -> "Adult"
#   >= 13 -> "Teen"
#   otherwise -> "Child"
# YOUR CODE HERE:
# age = 25
# category = cond do
#   # Your conditions here
# end

# Exercise 6: Comprehensions
# Use a comprehension to generate all pairs where x + y == 10
# for x, y in ranges where x + y == 10
# YOUR CODE HERE:
# pairs = for x <- 1..10, y <- 1..10, x + y == 10, do: {x, y}

IO.puts("")
IO.puts("Uncomment and complete the exercises above!")
IO.puts("We'll review your solutions together.")
