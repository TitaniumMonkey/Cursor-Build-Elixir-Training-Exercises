# Module 5: Processes & Message Passing
#
# This module covers:
# - Spawning processes
# - Send/receive message passing
# - Process linking
# - Introduction to GenServer
#
# Run this file: elixir exercises/05_processes.exs
# Or load in IEx: iex exercises/05_processes.exs

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("MODULE 5: Processes & Message Passing")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# ==============================================================================
# CONCEPT: What is a Process?
# ==============================================================================
# Processes are lightweight, isolated units of execution.
# They're NOT OS processes - they're Erlang/Elixir constructs (like green threads).
# Each process has its own mailbox and can send/receive messages.

IO.puts("--- Understanding Processes ---")
IO.puts("Processes are isolated - they can't share memory.")
IO.puts("Communication happens through message passing.")
IO.puts("Processes are cheap - you can spawn millions of them.")
IO.puts("")

# ==============================================================================
# CONCEPT: Spawning Processes
# ==============================================================================

IO.puts("--- Spawning a Simple Process ---")

# Spawn a process that does some work
pid = spawn(fn ->
  :timer.sleep(100)  # Simulate work
  IO.puts("Process finished its work!")
end)

IO.puts("Spawned process with PID: #{inspect(pid)}")
IO.puts("Process is running in the background...")
:timer.sleep(200)  # Wait for it to finish

IO.puts("")

# ==============================================================================
# CONCEPT: Send and Receive
# ==============================================================================

IO.puts("--- Basic Message Passing ---")

# Spawn a process that receives messages
echo_pid = spawn(fn ->
  receive do
    {:greet, name} ->
      IO.puts("Hello, #{name}!")
    {:goodbye, name} ->
      IO.puts("Goodbye, #{name}!")
    :stop ->
      IO.puts("Stopping...")
    other ->
      IO.puts("Unknown message: #{inspect(other)}")
  end
end)

# Send messages to the process
send(echo_pid, {:greet, "Alice"})
:timer.sleep(10)
send(echo_pid, {:goodbye, "Bob"})
:timer.sleep(10)
send(echo_pid, :stop)
:timer.sleep(10)

IO.puts("")

# ==============================================================================
# CONCEPT: Receiving Messages with Reply
# ==============================================================================

IO.puts("--- Request/Reply Pattern ---")

# Spawn a process that receives messages and replies
calculator_pid = spawn(fn ->
  receive do
    {:add, a, b, caller} ->
      result = a + b
      send(caller, {:result, result})
      IO.puts("Calculated: #{a} + #{b} = #{result}")
    {:multiply, a, b, caller} ->
      result = a * b
      send(caller, {:result, result})
      IO.puts("Calculated: #{a} * #{b} = #{result}")
    :stop ->
      :ok
  end
end)

# Send a request and wait for reply
my_pid = self()
send(calculator_pid, {:add, 5, 3, my_pid})

receive do
  {:result, result} -> IO.puts("Got result: #{result}")
after
  1000 -> IO.puts("Timeout!")
end

IO.puts("")

# ==============================================================================
# CONCEPT: Long-Running Process (Loop)
# ==============================================================================

IO.puts("--- Long-Running Process ---")

defmodule CounterProcess do
  def start(initial_value \\ 0) do
    spawn(fn -> loop(initial_value) end)
  end

  defp loop(count) do
    receive do
      {:increment} ->
        new_count = count + 1
        IO.puts("Count is now: #{new_count}")
        loop(new_count)

      {:decrement} ->
        new_count = count - 1
        IO.puts("Count is now: #{new_count}")
        loop(new_count)

      {:get, caller} ->
        send(caller, {:count, count})
        loop(count)

      :stop ->
        IO.puts("Counter stopping")
        :ok

      other ->
        IO.puts("Unknown message: #{inspect(other)}")
        loop(count)
    end
  end

  # Helper functions to send messages
  def increment(counter_pid), do: send(counter_pid, {:increment})
  def decrement(counter_pid), do: send(counter_pid, {:decrement})
  def get(counter_pid) do
    send(counter_pid, {:get, self()})
    receive do
      {:count, count} -> count
    after
      1000 -> nil
    end
  end
  def stop(counter_pid), do: send(counter_pid, :stop)
end

# Use the counter
counter = CounterProcess.start(10)
IO.puts("Started counter at 10")
:timer.sleep(10)

CounterProcess.increment(counter)
:timer.sleep(10)

CounterProcess.decrement(counter)
:timer.sleep(10)

current_count = CounterProcess.get(counter)
IO.puts("Current count: #{current_count}")
:timer.sleep(10)

CounterProcess.stop(counter)
:timer.sleep(10)

IO.puts("")

# ==============================================================================
# CONCEPT: Process Linking
# ==============================================================================

IO.puts("--- Process Linking ---")

# Linked processes - if one dies, the other is notified
linked_pid = spawn_link(fn ->
  IO.puts("I'm a linked process!")
  :timer.sleep(1000)
  IO.puts("Linked process finished")
end)

IO.puts("Spawned linked process")
IO.puts("If this process crashes, the parent will be notified")
:timer.sleep(1100)

IO.puts("")

# ==============================================================================
# CONCEPT: Introduction to GenServer
# ==============================================================================
# GenServer is the most common way to create processes in Elixir.
# It handles a lot of boilerplate for you: state management, error handling, etc.

IO.puts("--- GenServer Introduction ---")

defmodule CounterGenServer do
  use GenServer

  # Client API (functions you call)
  def start_link(initial_value \\ 0) do
    GenServer.start_link(__MODULE__, initial_value, name: __MODULE__)
  end

  def increment do
    GenServer.cast(__MODULE__, :increment)
  end

  def decrement do
    GenServer.cast(__MODULE__, :decrement)
  end

  def get do
    GenServer.call(__MODULE__, :get)
  end

  # Server callbacks (internal implementation)
  def init(initial_value) do
    {:ok, initial_value}
  end

  # Handle asynchronous messages (cast)
  def handle_cast(:increment, state) do
    new_state = state + 1
    IO.puts("Counter incremented to: #{new_state}")
    {:noreply, new_state}
  end

  def handle_cast(:decrement, state) do
    new_state = state - 1
    IO.puts("Counter decremented to: #{new_state}")
    {:noreply, new_state}
  end

  # Handle synchronous messages (call)
  def handle_call(:get, _from, state) do
    {:reply, state, state}
  end
end

# Start the GenServer
{:ok, _pid} = CounterGenServer.start_link(5)
IO.puts("Started GenServer counter at 5")
:timer.sleep(10)

CounterGenServer.increment()
:timer.sleep(10)

CounterGenServer.decrement()
:timer.sleep(10)

current = CounterGenServer.get()
IO.puts("GenServer count: #{current}")

IO.puts("")
IO.puts("GenServer handles:")
IO.puts("  - State management")
IO.puts("  - Error recovery")
IO.puts("  - Message queuing")
IO.puts("  - Clean shutdown")

IO.puts("")

# ==============================================================================
# EXERCISES FOR YOU
# ==============================================================================

IO.puts("=" <> String.duplicate("=", 60))
IO.puts("EXERCISES - Your Turn!")
IO.puts("=" <> String.duplicate("=", 60))
IO.puts("")

# Exercise 1: Simple message passing
# Spawn a process that receives a message with a name
# and replies with "Hello, <name>!"
# YOUR CODE HERE:
# greeter_pid = spawn(fn ->
#   receive do
#     # Your receive block
#   end
# end)
# # Send a message and receive the reply

# Exercise 2: Create a simple calculator process
# Create a process that can handle:
#   {:add, a, b, caller} -> send result back
#   {:multiply, a, b, caller} -> send result back
#   :stop -> exit
# YOUR CODE HERE:
# defmodule SimpleCalculator do
#   def start do
#     spawn(fn -> # Your loop
#   end
# end

# Exercise 3: Build a counter with process
# Create a Counter module similar to CounterProcess above,
# but add a {:reset} message that sets count back to 0
# YOUR CODE HERE:
# defmodule MyCounter do
#   def start(initial \\ 0) do
#     # Your implementation
#   end
# end

# Exercise 4: Create a GenServer
# Create a GenServer that stores a list of names
# It should handle:
#   {:add, name} -> add name to list
#   {:list} -> return all names
#   {:clear} -> clear the list
# YOUR CODE HERE:
# defmodule NameStore do
#   use GenServer
#
#   # Client API
#   # Server callbacks
# end

# Exercise 5: Process linking experiment
# Spawn a linked process that intentionally crashes (raise "Error")
# Catch the exit signal in the parent
# YOUR CODE HERE:
# Process.flag(:trap_exit, true)  # Trap exit signals
# linked = spawn_link(fn ->
#   raise "Intentional error"
# end)
# receive do
#   # Handle the exit signal
# end

IO.puts("")
IO.puts("Uncomment and complete the exercises above!")
IO.puts("We'll review your solutions together.")
