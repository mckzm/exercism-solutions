# Poetry Club Door Policy

Welcome to Poetry Club Door Policy on Exercism's Tcl Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Strings

In Tcl, strings are immutable sequences of Unicode codepoints.
Most string operations live under the `string` command and return a new string without modifying any variable in place.

### Unicode and String Length (`string length`)

Tcl 9 represents every character -- including accented letters, symbols, and emoji -- as a single Unicode codepoint.
You can write Unicode characters directly in UTF-8 source files, or escape them with `\uXXXX` (up to 4 hex digits) and `\UXXXXXXXX` (up to 8 hex digits) inside double quotes or unbraced words:

```tcl
set word "caf\u00e9"
puts $word
# => café

puts [string length $word]
# => 4

puts [string length "🎵"]
# => 1
```

### Indexing and Slicing (`string index`, `string range`)

Tcl strings use zero-based codepoint indices:

- `string index $str $idx` returns the single character at `$idx` (or `""` if `$idx` is out of bounds).
- `string range $str $first $last` returns the substring from `$first` through `$last`, **inclusive** on both ends.

In addition to plain integers, indices can use `end` for the last character and simple `+` or `-` offsets such as `end-1` or `0+2` (with **no spaces** inside the index expression):

```tcl
set tag "release-v9"

puts [string index $tag 0]
# => r

puts [string index $tag end]
# => 9

puts [string range $tag 0 6]
# => release

puts [string range $tag end-1 end]
# => v9
```

### Trimming Characters (`string trim`, `trimleft`, `trimright`)

Use `string trim` to strip leading and trailing whitespace, or `string trimleft` and `string trimright` to strip from one side only.
If you pass an optional `chars` argument, Tcl removes any leading or trailing character that appears in `chars`:

```tcl
set raw "   hello world  \n"
puts [string trim $raw]
# => hello world

puts [string trim "---title---" "-"]
# => title
```

### Changing Case (`string toupper`, `tolower`, `totitle`)

`string toupper`, `string tolower`, and `string totitle` convert case across the entire string, or within an optional `first` and `last` index range:

```tcl
puts [string toupper "café"]
# => CAFÉ

puts [string tolower "QUIET PLEASE"]
# => quiet please

puts [string totitle "hELLO wORLD"]
# => Hello world

puts [string toupper "tcllang" 0 2]
# => TCLlang
```

Notice that `string totitle` capitalizes only the first character of the target range and lowercases all remaining characters in that range.

### Concatenating Strings (`string cat`)

In addition to double-quoted interpolation (`"$a$b"`) and in-place `append`, `string cat` concatenates any number of values directly and returns the combined string:

```tcl
set host "localhost"
set port 8080

puts [string cat "http://" $host ":" $port]
# => http://localhost:8080
```

## Instructions

A new poetry club has opened in town, and you are thinking of attending.
Because there have been incidents in the past, the club has a very specific door policy which you will need to master before attempting entry.

There are two doors at the poetry club, a front and a back door, and both are guarded.
To gain entry, you will need to work out the password of the day.

The password is always based on a poem and can be derived in a two-step process:

1. The guard will recite the poem, one line at a time, and you have to respond with an appropriate letter of that line.
2. The guard will now tell you all the letters you responded with at once, and you need to write them down on a piece of paper in a specific format.

The details of the process depend on which door you are trying to enter.

## 1. Get the first letter of a sentence

To determine the letters for the front door password, you need to respond with the first letter of each line of the poem that the guard recites to you.

To end up with a nice password, the members of the poetry club like to use **acrostic** poems.
This means that the first letter of each sentence forms a word.
Here is an example by one of their favorite writers, Michael Lockwood:

```text
Stands so high
Huge hooves too
Impatiently waits for
Reins and harness
Eager to leave
```

When the guard recites `Stands so high`, you will respond with `S`.
When the guard recites `Huge hooves too`, you will respond with `H`.

Define the `frontDoorResponse` procedure that takes a line of the poem as an argument and returns the first character of that line.

```tcl
frontDoorResponse "Stands so high"
# => S
```

## 2. Capitalize a word

Now that you have all the correct letters, all you need to do to get the password for the front door is to correctly capitalize the word.

Define the `frontDoorPassword` procedure that accepts a string (the combined letters you found in task 1) and returns it correctly capitalized: the first character uppercase and all remaining characters lowercase.

```tcl
frontDoorPassword "SHIRE"
# => Shire

frontDoorPassword "shire"
# => Shire
```

## 3. Get the last letter of a sentence

To determine the letters for the back door password, you need to respond with the last letter of each line of the poem that the guard recites to you.

The members of the poetry club are really clever.
The poem mentioned before is also **telestich**, which means that the last letter of each sentence also forms a word:

```text
Stands so high
Huge hooves too
Impatiently waits for
Reins and harness
Eager to leave
```

When the guard recites `Stands so high`, you will respond with `h`.
When the guard recites `Huge hooves too`, you will respond with `o`.

Note that sometimes the guard does stylistic pauses (in the form of whitespace) at the beginning or at the end of a line.
You will need to ignore those pauses to derive the correct letter.

Define the `backDoorResponse` procedure that takes a line of the poem as an argument and returns the last non-whitespace character of that line.

```tcl
backDoorResponse "Stands so high"
# => h

backDoorResponse "Stands so high   "
# => h
```

## 4. Be polite

To enter the poetry club via the back door, you need to be extra polite.
So to derive the password, this time you need to correctly capitalize the word and add `", please"` at the end.

Define the `backDoorPassword` procedure that accepts a string (the combined letters you found in task 3) and returns the polite version of the capitalized password.

```tcl
backDoorPassword "horse"
# => Horse, please
```

## Source

### Created by

- @glennj