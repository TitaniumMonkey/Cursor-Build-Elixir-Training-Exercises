# Quick Start Guide

## You're All Set! 🎉

Your Elixir learning environment is ready. Here's how to get started:

## Step 1: Complete the Assessment Quiz

Open `assessment_quiz.md` and work through the questions. This helps me understand your current level so I can tailor our learning.

**Tip:** You can test code snippets in IEx:
```bash
iex
# Then try: {name, age} = {"Alice", 30}
```

## Step 2: Start with Module 1

Begin with data structures - the foundation of everything:

```bash
# Run the exercises
elixir exercises/01_data_structures.exs

# Or load in IEx for interactive exploration
iex exercises/01_data_structures.exs
```

## Step 3: Work Through Exercises

Each exercise file contains:
- **Concepts** - Explanations with examples
- **Exercises** - Practice problems for you to solve

1. Read the concept sections
2. Study the examples
3. Uncomment and complete the exercises
4. Share your solutions with me for review

## Working in IEx

IEx (Interactive Elixir) is your best learning tool:

```bash
# Start IEx
iex

# Load an exercise file
c("exercises/01_data_structures.exs")

# Try things out
iex> list = [1, 2, 3]
iex> [head | tail] = list
iex> head
1

# Get help
iex> h Enum.map
```

## Learning Workflow

For each module:
1. **Read** the concept explanations
2. **Run** the examples to see them in action
3. **Experiment** in IEx
4. **Complete** the exercises
5. **Review** with me - ask questions!

## What's Next?

After you complete the assessment quiz and Module 1 exercises, we'll:
- Review your solutions together
- Discuss any concepts that need clarification
- Move on to the next module
- Connect concepts to real-world Phoenix usage

## Need Help?

- **Confused?** Ask me to explain differently
- **Stuck?** Share what you've tried
- **Want examples?** Ask for more!
- **Ready to move on?** Let me know!

## File Structure

```
Project Week 2/
├── assessment_quiz.md          # Start here!
├── README.md                   # Learning guide
├── QUICK_START.md             # This file
├── exercises/
│   ├── 01_data_structures.exs # Module 1
│   ├── 02_pattern_matching.exs # Module 2
│   ├── 03_functions.exs       # Module 3
│   ├── 04_control_flow.exs    # Module 4
│   ├── 05_processes.exs       # Module 5
│   └── 06_error_handling.exs  # Module 6
└── solutions/                  # Reference solutions
```

## Remember

- **There are no wrong answers** - learning is the goal
- **Experiment freely** - break things to understand them
- **Ask questions** - that's what I'm here for!
- **Take your time** - mastery comes with practice

Ready to begin? Start with `assessment_quiz.md` or jump into `exercises/01_data_structures.exs`! 🚀
