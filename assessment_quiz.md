# Initial Assessment Quiz

Welcome! This quiz helps me understand your current Elixir knowledge so I can tailor our learning journey. There are no wrong answers - be honest about what you know and don't know. This helps me teach you more effectively.

## Instructions

For each section:
1. Read the question/exercise
2. Try to answer or solve it
3. If you're unsure, that's perfectly fine - just note it
4. Explain your thinking (this is more valuable than the answer itself)

You can work through these in IEx or write code in a file. I'll review your responses with you.

---

## Section 1: Pattern Matching Basics

### Question 1.1
What does this code do, and what will `result` be?

```elixir
{name, age, city} = {"Alice", 30, "Portland"}
result = name
```

**Your answer:**
_Write your explanation here_

---

### Question 1.2
What happens when you run this code?

```elixir
[a, b, c] = [1, 2, 3, 4]
```

**Your answer:**
_Write your explanation here_

---

### Question 1.3
What's the difference between these two lines?

```elixir
x = 5
^x = 5  # using the pin operator
```

**Your answer:**
_Write your explanation here_

---

## Section 2: Data Structures

### Question 2.1
When would you use a **list** `[1, 2, 3]` vs a **tuple** `{1, 2, 3}` in Elixir?

**Your answer:**
_Write your explanation here_

---

### Question 2.2
Look at this code. Will `original_list` change after running `new_list`?

```elixir
original_list = [1, 2, 3]
new_list = [0 | original_list]
```

**Your answer:**
_Write your explanation here_

---

### Question 2.3
Given this map:
```elixir
user = %{name: "Alice", age: 30, city: "Portland"}
```

Write code to:
- Get the `name` value
- Update the `age` to 31
- Add a new field `email: "alice@example.com"`

**Your code:**
```elixir
# Your solutions here:

```

---

## Section 3: Functions & Modules

### Question 3.1
What's wrong with this code (if anything)?

```elixir
defmodule Math do
  def add(a, b) do
    a + b
  end
  
  def add(a) do
    add(a, 0)
  end
end
```

**Your answer:**
_Write your explanation here_

---

### Question 3.2
Convert this anonymous function to a named function in a module:

```elixir
multiply = fn x, y -> x * y end
```

**Your code:**
```elixir
# Your solution here:

```

---

### Question 3.3
What does function capture (`&`) do? Show an example.

**Your answer:**
_Write your explanation and example here_

---

## Section 4: Control Flow

### Question 4.1
When would you use `cond` vs `case` vs `if`?

**Your answer:**
_Write your explanation here_

---

### Question 4.2
What does this code do?

```elixir
result = case some_value do
  {:ok, data} -> "Success: #{data}"
  {:error, reason} -> "Failed: #{reason}"
  _ -> "Unknown"
end
```

**Your answer:**
_Write your explanation here_

---

### Question 4.3
Write a recursive function to sum all numbers in a list `[1, 2, 3, 4]` (should return `10`).

**Your code:**
```elixir
# Your solution here:

```

---

## Section 5: Processes & Concurrency

### Question 5.1
In simple terms, what is a process in Elixir? (No code needed, just your understanding)

**Your answer:**
_Write your explanation here_

---

### Question 5.2
What does this code do?

```elixir
pid = spawn(fn -> 
  receive do
    {:ping, sender} -> send(sender, :pong)
  end
end)
```

**Your answer:**
_Write your explanation here_

---

## Section 6: Immutability Understanding

### Question 6.1
This is a Python-style question (but we're learning Elixir concepts):
In Python, you might do: `my_list.append(4)` to modify a list. 

In Elixir, data is immutable. How would you "add" an item to a list?

**Your answer:**
_Write your explanation here_

---

### Question 6.2
Why does immutability help prevent bugs? (Think about multi-threaded code or concurrent processes)

**Your answer:**
_Write your explanation here_

---

## Reflection Questions

### What concepts feel most familiar to you?

_List them here_

---

### What concepts feel confusing or unclear?

_List them here_

---

### What do you most want to get better at?

_Write your answer here_

---

## How to Submit

1. Save this file with your answers
2. Run any code examples in IEx to test your understanding
3. Share your responses with me so we can discuss
4. Don't worry about getting everything right - this is about understanding where you are!

---

**Remember:** This isn't a test. It's a conversation starter to help me teach you better. Be honest, and let's build from there! 🚀
