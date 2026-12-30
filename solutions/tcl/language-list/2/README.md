# Language List

Welcome to Language List on Exercism's Tcl Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Lists

In Tcl, a list is an ordered sequence of elements.
Tcl lists are **value-based**.
Most list commands take a list value and return a new list without modifying any variable.
The list commands `lappend` and `lset` take a **variable name** (without `$`) and update that variable in place.

### Creating Lists (`list`)

Use the `list` command to build a list from arguments, especially when any element comes from a variable or command substitution:

```tcl
set lang "Tcl"
set langs [list $lang "Python" [string totitle "elixir"]]
puts $langs
# => Tcl Python Elixir
```

For purely literal elements with no substitutions, you can also write a braced list such as `{Python Tcl Elixir}` or `{}` for an empty list.
Remember that braces suppress `$var` and `[cmd]` substitution, so use `list` whenever you need evaluated values.

### Length, Indexing, and Slicing (`llength`, `lindex`, `lrange`)

Tcl lists are zero-indexed and support index expressions such as `0`, `end`, `end-1`, and `0+2` (with no spaces):

```tcl
set langs [list "Python" "Tcl" "Elixir" "Rust"]

puts [llength $langs]
# => 4

puts [lindex $langs 1]
# => Tcl

puts [lindex $langs end]
# => Rust

puts [lrange $langs 1 2]
# => Tcl Elixir
```

- `llength $list` returns the number of elements.
- `lindex $list $idx` returns the element at `$idx`, or `""` if `$idx` is out of bounds.
- `lrange $list $first $last` returns a new list containing elements from `$first` through `$last`, **inclusive** on both ends.

### Updating Lists (`lappend`, `linsert`, `lreplace`, `lset`)

`lappend` and `lset` mutate a variable in place, while `linsert` and `lreplace` return a new list:

```tcl
set langs [list "Python" "Tcl"]

# Append in place (pass the variable name, not $langs)
lappend langs "Elixir" "Rust"
puts $langs
# => Python Tcl Elixir Rust

# Insert before index 1 (returns a new list)
set langs [linsert $langs 1 "Go"]
puts $langs
# => Python Go Tcl Elixir Rust

# Replace or delete a range (returns a new list)
set langs [lreplace $langs 1 1]
puts $langs
# => Python Tcl Elixir Rust

# Overwrite an element in place (pass the variable name)
lset langs 0 "C"
puts $langs
# => C Tcl Elixir Rust
```

Passing zero replacement elements to `lreplace` removes the range from `$first` through `$last`.

### Searching, Sorting, and Reversing (`lsearch`, `lsort`, `lreverse`)

- `lsearch` finds matching elements and defaults to **glob** (wildcard) matching (use `-exact` for literal matching, `-all` for all matches, `-inline` to return values instead of indices, and `-not` to invert the match).
- `lsort` returns a sorted copy (alphabetically by default, or pass `-integer` for numbers and `-decreasing` to sort in reverse).
- `lreverse` returns a new list with the elements in reverse order.

```tcl
set langs [list "Tcl" "Python" "Elixir" "Rust"]

puts [lsearch -exact $langs "Elixir"]
# => 2

puts [lsearch -all -inline -not -exact $langs "Python"]
# => Tcl Elixir Rust

puts [lsort $langs]
# => Elixir Python Rust Tcl

puts [lreverse $langs]
# => Rust Elixir Python Tcl
```

### Destructuring (`lassign`)

`lassign` unpacks elements of a list into one or more variables and returns any remaining unassigned elements as a list:

```tcl
set langs [list "Tcl" "Elixir" "Rust" "Go"]
set rest [lassign $langs first second]

puts $first
# => Tcl

puts $second
# => Elixir

puts $rest
# => Rust Go
```

If the list has fewer elements than variables, the extra variables are set to `""`.

## Instructions

In this exercise, you will implement a set of helpers to manage a list of programming languages you want to learn.

## 1. Create a new language list

Define a procedure `newList` that takes no arguments and returns an empty list:

```tcl
newList
# => {}
```

## 2. Add a language to the list

Define a procedure `addLanguage` that takes a list of languages and a new language name, and returns a list with the new language appended at the end:

```tcl
addLanguage {Tcl Python} "Elixir"
# => Tcl Python Elixir
```

## 3. Remove a language from the list

Define a procedure `removeLanguage` that takes a list of languages and a language name, and returns a list with all exact occurrences of that language removed:

```tcl
removeLanguage {Tcl Python Elixir} "Python"
# => Tcl Elixir
```

Be careful that characters such as `*` or `?` in the language name are matched literally, not as glob wildcards.

## 4. Access languages by position

Define three procedures to inspect elements and slices of a list:

- `firstLanguage languages`: returns the first language in the list (or `""` if the list is empty).
- `lastLanguage languages`: returns the last language in the list (or `""` if the list is empty).
- `sliceLanguages languages first last`: returns a sublist from index `first` through index `last`, inclusive.

```tcl
firstLanguage {Tcl Elixir Rust}
# => Tcl

lastLanguage {Tcl Elixir Rust}
# => Rust

sliceLanguages {Tcl Python Elixir Rust Go} 1 3
# => Python Elixir Rust
```

## 5. Insert and replace languages

Define two procedures to update a list at a given index:

- `insertLanguage languages index lang`: returns a new list with `lang` inserted before `index`.
- `replaceLanguage languages index lang`: returns a list with the element at `index` replaced by `lang`.

```tcl
insertLanguage {Tcl Elixir Rust} 1 "Python"
# => Tcl Python Elixir Rust

replaceLanguage {Tcl Python Rust} 1 "Elixir"
# => Tcl Elixir Rust
```

## 6. Count, sort, and reverse languages

Define three procedures to summarize and reorder a list:

- `countLanguages languages`: returns the number of languages in the list.
- `sortLanguages languages`: returns a new list sorted alphabetically.
- `reverseLanguages languages`: returns a new list with the languages in reverse order.

```tcl
countLanguages {Tcl Python Elixir Rust}
# => 4

sortLanguages {Tcl Python Elixir Rust}
# => Elixir Python Rust Tcl

reverseLanguages {Tcl Python Elixir Rust}
# => Rust Elixir Python Tcl
```

## 7. Split the first language from the rest

Define a procedure `splitFirstLanguage` that takes a list of languages and returns a two-element list containing:

1. The first language (or `""` if the list is empty).
2. A list of all remaining languages (or `{}` if none remain).

```tcl
splitFirstLanguage {Tcl Python Elixir}
# => Tcl {Python Elixir}

splitFirstLanguage {}
# => {} {}
```

## Source

### Created by

- @glennj