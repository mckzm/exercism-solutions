# Tracks on Tracks on Tracks

Welcome to Tracks on Tracks on Tracks on Exercism's Tcl Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## List Iteration

Tcl's [Loops][loops] concept introduced single-variable `foreach` for visiting each element of a list.
Beyond basic `foreach`, Tcl provides multi-variable and multi-list iteration, `lmap` for transforming lists, `lfilter` (Tcl 9.1) for selecting elements, and `lseq` (Tcl 9.0) for generating numeric sequences.

### Multi-Variable and Multi-List `foreach`

A single `foreach` loop can unpack multiple consecutive elements per iteration by passing a **list of variable names** as the first argument:

```tcl
set pairs {Tcl 1988 Python 1991 Elixir 2012}

foreach {lang year} $pairs {
    puts "$lang ($year)"
}
# => Tcl (1988)
# => Python (1991)
# => Elixir (2012)
```

You can also iterate over **multiple lists in parallel** by alternating variable-list and value-list arguments:

```tcl
set langs {Tcl Python Elixir}
set levels {core track track}

foreach lang $langs level $levels {
    puts "$lang: $level"
}
# => Tcl: core
# => Python: track
# => Elixir: track
```

If one list is shorter than another, `foreach` continues until the longest list is exhausted and assigns `""` to variables from the shorter lists.

### Transforming Lists (`lmap`)

`lmap` has the same iteration syntax as `foreach`, but instead of returning `""`, it collects the result of evaluating the body on each iteration into a new list:

```tcl
set nums {1 2 3 4}
set squares [lmap n $nums {expr {$n * $n}}]
puts $squares
# => 1 4 9 16
```

Like `foreach`, `lmap` supports multiple variables per list and parallel iteration over multiple lists:

```tcl
set langs {Tcl Python Elixir}
set counts {12 45 30}

set labels [lmap lang $langs count $counts {
    set label "$lang ($count)"
}]
puts $labels
# => {Tcl (12)} {Python (45)} {Elixir (30)}
```

### Filtering Lists (`lfilter`, Tcl 9.1)

`lfilter` (added in Tcl 9.1) shares the same loop structure as `foreach` and `lmap`, but keeps only the elements for which the body script evaluates to a boolean true value:

```tcl
set nums {1 2 3 4 5 6}
set evens [lfilter n $nums {expr {$n % 2 == 0}}]
puts $evens
# => 2 4 6
```

Like `foreach` and `lmap`, `lfilter` supports multiple variables and parallel lists, always collecting values from the **first** variable:

```tcl
set tracks {tcl python elixir}
set counts {85 140 120}
puts [lfilter track $tracks count $counts {expr {$count >= 100}}]
# => python elixir
```

Notice that the body of `lfilter` is a **Tcl script**, not a bare `expr` expression, so arithmetic or comparison conditions must use `expr {...}` (or a command returning a boolean such as `string is integer`).

### Generating Numeric Sequences (`lseq`, Tcl 9.0)

`lseq` (added in Tcl 9.0) builds a list of numbers directly, replacing many `for`-loop + `lappend` patterns:

```tcl
puts [lseq 5]
# => 0 1 2 3 4

puts [lseq 1 to 5]
# => 1 2 3 4 5

puts [lseq 10 .. 2 by -2]
# => 10 8 6 4 2
```

Because `lseq` returns an ordinary Tcl list, you can pass its result directly to `foreach`, `lmap`, or `lfilter`.

[loops]: https://exercism.org/tracks/tcl/concepts/loops

## Instructions

You are helping maintain an Exercism-style catalog of programming language tracks.
Each track has a slug, a display name, and an exercise count, and you need to generate, transform, filter, and combine track lists using Tcl's list iteration commands.

You have five tasks to implement.

## 1. Generate a sequence of track IDs

Define the `generateTrackIds` procedure that takes an integer `count` and returns a list of 1-based integer IDs from `1` through `count`.
If `count` is `0` or negative, return an empty list `{}`.

```tcl
generateTrackIds 5
# => 1 2 3 4 5

generateTrackIds 0
# =>
```

## 2. Format track titles

Define the `formatTrackTitles` procedure that takes a list of lowercase track slugs (`tracks`) and returns a new list with each slug converted to title case.

```tcl
formatTrackTitles {tcl python elixir rust}
# => Tcl Python Elixir Rust
```

## 3. Filter active tracks

Define the `filterActiveTracks` procedure that takes a list of track slugs (`tracks`), a parallel list of exercise counts (`counts`), and a minimum threshold (`minExercises`).
Return a list containing only the tracks whose corresponding exercise count is at least `minExercises`.

```tcl
filterActiveTracks {tcl python elixir rust} {85 140 120 95} 100
# => python elixir
```

## 4. Summarize track pairs

Define the `summarizeTrackPairs` procedure that takes a flat list of alternating track names and exercise counts (`pairs`).
Return a list of summary strings formatted as `"<track>: <count> exercises"`.

```tcl
summarizeTrackPairs {Tcl 85 Python 140}
# => {Tcl: 85 exercises} {Python: 140 exercises}
```

## 5. Pair tracks with ranks

Define the `pairTracksWithRanks` procedure that takes a list of track names (`tracks`) ordered from highest to lowest rank.
Return a list of strings formatted as `"#<rank> <track>"`, starting with rank `1`.

```tcl
pairTracksWithRanks {Tcl Elixir Python}
# => {#1 Tcl} {#2 Elixir} {#3 Python}
```

## Source

### Created by

- @glennj