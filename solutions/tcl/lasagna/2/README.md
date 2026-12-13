# Lucian's Luscious Lasagna

Welcome to Lucian's Luscious Lasagna on Exercism's Tcl Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Basics

Tcl (Tool Command Language) has a remarkably uniform syntax: every statement is a command followed by zero or more space-separated arguments.

```tcl
command arg1 arg2
```

Commands are separated by newlines or semicolons (`;`).
Even variable assignment, procedure definitions, and control flow are just commands.

### Variables (`set`)

Use the `set` command to assign a value to a variable.
To read a variable's value, prefix its name with `$`.

```tcl
set name "Tcl"
puts "Hello, $name!"
```

In this snippet, `set` assigns `"Tcl"` to `name`, and `$name` substitutes that value into the argument passed to `puts`.

### Output (`puts`)

The `puts` command prints a string followed by a newline to standard output.

```tcl
puts "Hello, World!"
```

### Procedures (`proc` and `return`)

Tcl uses the term "procedure" where other languages use a term like function or subroutine.
Define reusable procedures with `proc`, which takes a name, a space-separated parameter list in braces (`{}` if there are no parameters), and a body in braces.

```tcl
proc greet {name} {
    return "Hello, $name!"
}

puts [greet "Ada"]
```

Square brackets `[...]` perform command substitution: Tcl runs `greet "Ada"` and substitutes its return value into the `puts` command.

Use `{}` for a procedure with no parameters, and separate multiple parameter names with spaces rather than commas:

```tcl
proc version {} {
    return "1.0"
}

proc full_name {first last} {
    return "$first $last"
}
```

A procedure automatically returns the result of its last executed command, so `return` is optional at the end of a procedure body.
Use `return` when you want to exit early or make the return value explicit.

### Arithmetic (`expr`)

Tcl does not evaluate mathematical expressions directly: as with everything else in Tcl, arithmetic is done by a command.
That command is `expr`.
Wrap the expression in braces (`{...}`) so Tcl evaluates it cleanly.

```tcl
set sum [expr {1 + 2 + 3}]
```

### Comments (`#`)

A `#` starts a comment, but only where Tcl expects a command name -- at the start of a line or after a semicolon.

```tcl
# This is a valid comment.
set x 42 ;# This inline comment works because of the semicolon.
```

## Instructions

Lucian's girlfriend is on her way home, and he hasn't cooked their anniversary dinner!

In this exercise, you're going to write some code to help Lucian cook an exquisite lasagna from his favorite cook book.

You have four tasks, all related to the time spent cooking the lasagna.

## 1. Define the expected oven time in minutes

Define the `expectedMinutesInOven` procedure that takes no arguments and returns how many minutes the lasagna should be in the oven.
According to the cooking book, the expected oven time in minutes is `40`:

```tcl
expectedMinutesInOven
# => 40
```

## 2. Calculate the remaining oven time in minutes

Define the `remainingMinutesInOven` procedure that takes the actual minutes the lasagna has been in the oven as an argument and returns how many minutes the lasagna still has to remain in the oven, based on the expected oven time in minutes from the previous task.

```tcl
remainingMinutesInOven 30
# => 10
```

## 3. Calculate the preparation time in minutes

Define the `preparationTimeInMinutes` procedure that takes the number of layers you added to the lasagna as an argument and returns how many minutes you spent preparing the lasagna, assuming each layer takes you `2` minutes to prepare.

```tcl
preparationTimeInMinutes 3
# => 6
```

## 4. Calculate the total working time in minutes

Define the `totalTimeInMinutes` procedure that takes two arguments: the first argument is the number of layers you added to the lasagna, and the second argument is the number of minutes the lasagna has been in the oven.
The procedure should return how many minutes in total you've worked on cooking the lasagna, which is the sum of the preparation time in minutes, and the time in minutes the lasagna has spent in the oven at the moment.

```tcl
totalTimeInMinutes 3 20
# => 26
```

## Source

### Created by

- @glennj