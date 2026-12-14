# Lucian's Luscious Lasagna

Welcome to Lucian's Luscious Lasagna on Exercism's MoonScript Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Basics

MoonScript is a dynamic language that compiles to Lua.
It is expression-oriented, meaning most code constructs evaluate to a value.
Instead of curly braces or `end` keywords, MoonScript uses **significant whitespace** -- line breaks and consistent indentation -- to group blocks of code.
The language accepts any consistent indentation (spaces or tabs); by convention, this track uses 2 spaces per indentation level and avoids tabs.

### Comments and variables

Single-line comments start with `--` and continue to the end of the line.

Variables are dynamically typed and created by assigning a value with `=`.
Every newly assigned variable is **local by default** to the file or indented block where it first appears.
By convention, variable and function names use `snake_case`, while values intended to remain constant use `SCREAMING_SNAKE_CASE`.

```moonscript
-- Constants and variables are local by default
PIXELS_PER_UNIT = 16
grid_width = 10
grid_width = 12 -- updates the existing variable
```

### Basic arithmetic

MoonScript supports standard arithmetic operators including addition (`+`), subtraction (`-`), unary negation (`-x`), and multiplication (`*`).
Multiplication (`*`) has higher precedence than addition (`+`) and subtraction (`-`), and parentheses `(...)` group operations when you need a different evaluation order.

```moonscript
subtotal = 20 + 5 * 3     -- 35
adjusted = (20 + 5) * 3   -- 75
remaining = 100 - subtotal -- 65
```

### Functions and implicit returns

Functions are values created with the thin arrow `->` and assigned to variables.
List any parameters inside parentheses before `->`.
When a function takes no arguments, the empty `()` parameter list is optional in MoonScript and omitted by convention on this track.
For a multi-line function, indent its body on the lines below `->`.

MoonScript functions **implicitly return** the value of the last expression evaluated in their body -- no `return` keyword is needed.
Note that variable assignment (`=`) does not return a value, so the final line of a function must be the expression you want to return rather than an assignment.

```moonscript
DEFAULT_MARGIN = 8

-- Zero-argument function (no parentheses before ->)
default_margin = -> DEFAULT_MARGIN

-- Single-line function with one parameter
double_span = (span) -> span * 2

-- Multi-line function with an indented body
framed_width = (content_width, border_width) ->
  total_borders = border_width * 2
  content_width + total_borders
```

### Calling functions

Call a zero-argument function by placing `!` right after its name (`default_margin!`) or by using empty parentheses (`default_margin()`); this track prefers `!`.
When passing arguments, you can attach parentheses directly to the function name with no space in between, as in `framed_width(120, 4)`.
Alternatively, omit the parentheses and separate the function name from its arguments with a space, as in `framed_width 120, 4`.

When using a function call inside an arithmetic expression, either write `double_span(10)` with argument parentheses or group the call as `(double_span 10)`.
Without parentheses, `double_span 10 + 5` passes `10 + 5` as the argument to `double_span` instead of adding `5` to the result.

```moonscript
margin = default_margin!              -- 8
box = framed_width 120, 4             -- 128

padded_a = double_span(10) + margin   -- 28
padded_b = (double_span 10) + margin  -- 28
```

### Returning a module table

Each MoonScript file acts as a module that implicitly returns its final expression when loaded by another file.
To export functions or constants, a module ends with a **table** (`{ ... }`), which is MoonScript and Lua's built-in container for `name: value` entries.

When functions in a module reference constants or one another, a clean pattern is to define local bindings first, then export them on the final line using `:name` shorthand (which expands to `name: name`).
Note that the leading `:` on each name is required to export it as a named table entry:

```moonscript
BASE_POINTS = 50

default_lives = -> 3

streak_bonus = (wins) -> wins * 10

total_score = (wins) ->
  BASE_POINTS + streak_bonus(wins)

{ :BASE_POINTS, :default_lives, :streak_bonus, :total_score }
```

When exported entries do not need to reference one another, you can also define them directly inside the returned table using `name: value` pairs (commas are optional when entries appear on separate lines):

```moonscript
{
  BASE_POINTS: 50
  default_lives: -> 3
  streak_bonus: (wins) -> wins * 10
}
```

Entries defined inline inside `{ ... }` are table fields rather than local variables, so they cannot refer to sibling entries by bare name.

When another file (such as a test suite) loads the module into a variable like `scoring`, it accesses exported entries on the returned table with dot notation: `scoring.BASE_POINTS`, `scoring.default_lives!`, or `scoring.streak_bonus 3`.

## Instructions

Lucian's girlfriend is on her way home, and he hasn't cooked their anniversary dinner!

In this exercise, you are going to write MoonScript code to help Lucian cook an exquisite lasagna from his favorite cookbook.
You have four tasks, all related to the time spent cooking the lasagna.

Export all four functions in the module table returned at the end of `lucians_luscious_lasagna.moon`.
In the examples below, `lasagna` represents that returned module table.

## 1. Define the expected oven time in minutes

Define and export the `expected_minutes_in_oven` function, which takes no arguments and returns how many minutes the lasagna should be in the oven.
According to the cookbook, the expected oven time in minutes is `40`.

```moonscript
lasagna.expected_minutes_in_oven!
-- 40
```

## 2. Calculate the remaining oven time in minutes

Define and export the `remaining_minutes_in_oven` function, which takes the actual minutes the lasagna has been in the oven (`actual_minutes_in_oven`) and returns how many minutes the lasagna still needs to remain in the oven, based on the expected oven time from the previous task.
You can assume `actual_minutes_in_oven` is a non-negative number up to the expected oven time.

```moonscript
lasagna.remaining_minutes_in_oven 30
-- 10
```

## 3. Calculate the preparation time in minutes

Define and export the `preparation_time_in_minutes` function, which takes the number of layers you added to the lasagna (`number_of_layers`) and returns how many minutes you spent preparing the lasagna, assuming each layer takes `2` minutes to prepare.
You can assume `number_of_layers` is a positive whole number.

```moonscript
lasagna.preparation_time_in_minutes 2
-- 4
```

## 4. Calculate the elapsed working time in minutes

Define and export the `elapsed_time_in_minutes` function, which takes two arguments in order: `number_of_layers` (the number of layers added to the lasagna) and `actual_minutes_in_oven` (the number of minutes the lasagna has already spent in the oven).
The function should return how many minutes in total you have worked on cooking the lasagna, which is the sum of your preparation time in minutes and the time in minutes the lasagna has spent in the oven so far.

```moonscript
lasagna.elapsed_time_in_minutes 3, 20
-- 26
```

## Source

### Created by

- @glennj