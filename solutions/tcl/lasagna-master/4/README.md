# Lasagna Master

Welcome to Lasagna Master on Exercism's Tcl Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Procedures

In Tcl, procedures are commands created at runtime with `proc`:

```tcl
proc name {param1 param2} {
    # body
}
```

Beyond fixed positional parameters, `proc` supports default parameter values, variadic arguments via `args`, early `return` for guard clauses, and runtime inspection with `info`.

### Positional Parameters

By default, every name in the parameter list is a required positional parameter, matched left to right when the procedure is called:

```tcl
proc rectangle_area {width height} {
    return [expr {$width * $height}]
}

puts [rectangle_area 4 5]
# => 20
```

Calling `rectangle_area` with fewer or more than two arguments raises a `wrong # args` error.

### Default Parameter Values

To give a parameter a default value, wrap the parameter name and its default in braces as a two-element list `{paramName defaultValue}`:

```tcl
proc greet {name {greeting "Hello"}} {
    return "$greeting, $name!"
}

puts [greet "Ada"]
# => Hello, Ada!

puts [greet "Ada" "Welcome"]
# => Welcome, Ada!
```

Place parameters with defaults after all required parameters so callers can omit them from right to left.

### Variadic Procedures (`args`)

When the **last** parameter in the parameter list is literally named `args`, Tcl collects any remaining arguments into a list bound to `args`:

```tcl
proc sum_all {args} {
    set total 0
    # `foreach` visits each element in the list `$args` one by one
    foreach n $args {
        incr total $n
    }
    return $total
}

puts [sum_all]
# => 0

puts [sum_all 3 5 7]
# => 15
```

You can combine required parameters, default parameters, and `args` in the same signature:

```tcl
proc format_entry {label {sep ": "} args} {
    return "$label$sep$args"
}

puts [format_entry "Tags" " -> " tcl 9 procs]
# => Tags -> tcl 9 procs
```

If the caller passes no extra arguments, `args` is the empty list `{}`.

### Early `return`

A procedure implicitly returns the result of the last command executed in its body.
Use `return` to exit early -- for example, in guard clauses or as soon as a loop finds a match:

```tcl
proc safe_divide {a b} {
    if {$b == 0} {
        return "cannot divide by zero"
    }
    expr {double($a) / $b}
}

puts [safe_divide 10 0]
# => cannot divide by zero
```

Calling `return` with no value returns the empty string `""`.

### Inspecting Parameters (`info args` and `info default`)

Tcl lets you inspect a procedure's signature at runtime using the `info` command.
This is useful for tools that work on other procedures, such as generating usage messages or wrapping a command with logging.
The two subcommands for parameters are:

- `info args procName` returns a list of the procedure's parameter names in order.
- `info default procName argName varName` checks whether `argName` has a default value; if it does, it stores that value in the variable named `varName` (passed without `$`) and returns `1`, otherwise it stores `""` and returns `0`.

```tcl
proc connect {host {port 443} args} {
    return "$host:$port ($args)"
}

puts [info args connect]
# => host port args

if {[info default connect port default_port]} {
    puts "Default port is $default_port"
}
# => Default port is 443
```

## Instructions

In this exercise, you will write helper procedures to prepare Lucian's lasagna -- handling optional arguments, variadic layer lists, early returns, and signature inspection.
No `proc` skeletons are provided in `lasagna-master.tcl`, so define each procedure yourself using the exact procedure and parameter names given in each task (Task 5 inspects parameter names directly).

You have five tasks.

## 1. Determine whether the lasagna is done

Implement the `cookingStatus` procedure that takes an optional `remainingTime` parameter in minutes:

- If `remainingTime` is `0`, return `"Lasagna is done."`.
- If `remainingTime` is greater than `0`, return `"Not done, please wait."`.
- If the caller omits `remainingTime`, return `"You forgot to set the timer."`.

```tcl
cookingStatus 12
# => Not done, please wait.

cookingStatus
# => You forgot to set the timer.
```

## 2. Estimate the preparation time

Implement the `preparationTime` procedure that takes `layerCount` (the number of layers) and an optional `avgPrepTime` in minutes.
When `avgPrepTime` is omitted, it should default to `2`.
Return the total preparation time in minutes.

```tcl
preparationTime 5
# => 10

preparationTime 5 3
# => 15
```

## 3. Compute the amounts of noodles and sauce needed

Implement the `quantities` procedure that accepts zero or more layer names via variadic `args`.
For each `"noodles"` layer, add `50` grams of noodles; for each `"sauce"` layer, add `0.2` liters of sauce.
Other layers do not require noodles or sauce.
Return a two-element list `{noodlesGrams sauceLiters}` (using `0` and `0.0` when none are needed).

```tcl
quantities sauce noodles sauce meat mozzarella noodles
# => 100 0.4
```

## 4. Scale the recipe

The original recipe makes `2` portions.
Implement the `scaleRecipe` procedure that takes a required `portions` count followed by zero or more ingredient amounts via variadic `args`.
Return a list of each amount scaled to the requested number of portions.
If `portions` is `0` or negative, or if no amounts are provided, return `{}` early.

```tcl
scaleRecipe 4 100 0.4 200
# => 200.0 0.8 400.0
```

## 5. Inspect optional parameters

Implement the `optionalParams` procedure that takes a procedure name `procName`.
Use `info args` and `info default` to return a list of the parameter names in `procName` that have a default value, in declaration order.

```tcl
optionalParams preparationTime
# => avgPrepTime
```

## Source

### Created by

- @glennj