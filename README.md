# Elixir Core Fundamentals - Learning Guide

## Welcome! 👋

This is your structured learning path to master core Elixir concepts. As your tutor, I'll guide you through each module with hands-on exercises, detailed explanations, and practical examples.

## Your Learning Journey

### Phase 1: Foundation Assessment & Setup ✅
- [x] Environment verification
- [ ] Complete initial assessment quiz
- [ ] Set up practice workspace

### Phase 2: Core Concepts Deep Dive (Weeks 1-2)
1. **Module 1**: Data Structures & Immutability
2. **Module 2**: Pattern Matching Mastery
3. **Module 3**: Functions & Modules
4. **Module 4**: Control Flow & Enumeration

### Phase 3: Advanced Patterns (Weeks 3-4)
5. **Module 5**: Processes & Message Passing
6. **Module 6**: Error Handling & Structs

### Phase 4: Integration & Practice (Week 5+)
7. **Module 7**: Putting It All Together

## How to Use This Guide

### Working with Exercises

Each exercise file (`.exs` extension) is a **script** that you can:
- Run directly: `elixir exercises/01_data_structures.exs`
- Load in IEx: `iex -S mix` (if using Mix) or `iex exercises/01_data_structures.exs`
- Open in your editor and work through line by line

### IEx (Interactive Elixir) - Your Practice Tool

IEx is your best friend for learning. Use it to experiment:

```bash
# Start IEx
iex

# Load a file in IEx
c("exercises/01_data_structures.exs")

# Try things out:
iex> 1 + 1
iex> [1, 2, 3] |> Enum.map(fn x -> x * 2 end)
```

### Learning Workflow

1. **Read the Concept** - Each module explains the "why"
2. **Study Examples** - See the pattern in action
3. **Complete Exercises** - Write your own solutions
4. **Compare & Discuss** - Review with your tutor (me!)
5. **Apply to Real Code** - Connect to Phoenix/your codebase

## Key Principles We'll Emphasize

### 1. Immutability
Data never changes - we create new data instead. This prevents bugs and makes code predictable.

### 2. Pattern Matching
Elixir's superpower. It's assignment, conditional logic, and data extraction all in one elegant syntax.

### 3. Functions as First-Class Citizens
Functions are values you can pass around, just like data. This enables powerful abstractions.

### 4. Concurrency Through Processes
Elixir's lightweight processes let you build robust, fault-tolerant systems.

## Getting Help

- **Stuck?** Review the concept explanation
- **Confused?** Ask me to break it down differently
- **Want examples?** Check the solutions folder (but try first!)
- **Ready for next step?** Complete the assessment questions

## Daily Practice Tips

- Spend 15-20 minutes daily on exercises
- Experiment in IEx - break things to understand them
- Explain concepts back to me in your own words
- Connect each concept to real-world usage in your codebase

## Next Steps

1. Complete the **initial assessment quiz** in `assessment_quiz.md`
2. Start with **Module 1: Data Structures** when ready
3. Work through exercises at your own pace
4. Ask questions along the way!

Let's build your Elixir confidence, one concept at a time! 🚀
