# Poetry Club Door Policy

Welcome to Poetry Club Door Policy on Exercism's MoonScript Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Strings

Strings in MoonScript are immutable sequences of bytes, inherited from Lua.
For standard ASCII text, each character is a single byte.
You can write string literals using either single quotes (`'...'`) or double quotes (`"..."`).

### Quotes, escapes, and interpolation

Both single-quoted and double-quoted strings support standard escape sequences such as `\n` (newline), `\t` (tab), `\\` (backslash), `\"`, and `\'`.
Only **double-quoted** strings support `#{expr}` interpolation, which evaluates any MoonScript expression and inserts its string representation:

```moonscript
name = 'Annalyn'
greeting = "Hello, #{name}!"      -- "Hello, Annalyn!"
literal = 'Hello, #{name}!'       -- "Hello, #{name}!" (not interpolated)
sum_text = "2 + 3 = #{2 + 3}"     -- "2 + 3 = 5"
```

### Concatenation and length

Use `..` to join two strings together, and `..=` to append to an existing string variable.
The `#` length operator returns the number of bytes in a string.

```moonscript
full = 'Poetry' .. ' ' .. 'Club'  -- "Poetry Club"

title = 'Door'
title ..= ' Policy'               -- "Door Policy"

size = #title                     -- 11
```

### String methods and 1-based indexing

Every string has access to Lua's built-in `string` library functions as methods.
Call a method with MoonScript's backslash `\` operator, which passes the string as the first argument.
Zero-argument methods can be called with `!` (preferred on this track) or `()`.
Methods can also be chained together.
When chaining method calls, use parentheses on any intermediate call that takes arguments (for example, `word\sub(1, 1)\upper!`).
Without parentheses, a space-separated call consumes everything after it as its argument list:

```moonscript
word = 'moon'
loud = word\upper!                -- "MOON"
quiet = loud\lower!               -- "moon"
first = word\sub 1, 1             -- "m" (1-based indexing!)
initial = word\sub(1, 1)\upper!   -- "M"
```

Note that `word\sub 1, 1` is equivalent to calling `string.sub word, 1, 1` from Lua's built-in `string` library.

Unlike zero-based languages, **MoonScript and Lua use 1-based inclusive indices**:

- `str\sub 1, 3` returns the bytes (or ASCII characters) at positions `1`, `2`, and `3`.
- Negative indices count backward from the end of the string (`-1` is the last byte).
- Omitting the second argument (`str\sub 2`) slices from index `2` through the end of the string.

```moonscript
phrase = 'Stands so high'
head = phrase\sub 1, 6            -- "Stands"
tail = phrase\sub 8               -- "so high"
last_char = phrase\sub -1         -- "h"
```

Other helpful `string` methods include `rep` (repeat a string `n` times) and `reverse` (reverse a string).
When calling a method directly on a string literal rather than a variable, wrap the literal in parentheses:

```moonscript
echo = ('ha')\rep 3               -- "hahaha"
backwards = ('moon')\reverse!     -- "noom"
```

## Instructions

A new poetry club has opened in town, and you're thinking of attending.
Because there have been incidents in the past, the club has a very specific door policy which you'll need to master before attempting entry.

There are two doors at the poetry club, a front and a back door, and both are guarded.
To gain entry, you'll need to work out the password of the day.

The password is always based on a poem and can be derived in a two-step process.

1. The guard will recite the poem, one line at a time and you have to respond with an appropriate letter of that line.
2. The guard will now tell you all the letters you responded with at once, and you need to write them down on a piece of paper in a specific format.

The details of the process depend on which door you are trying to enter.

## 1. Get the first letter of a sentence

To determine the letters for the front door password, you need to respond with the first letter of the line of the poem that the guard recites to you.

To end up with a nice password, the members of the poetry club like to use _acrostic_ poems.
This means that the first letter of each sentence forms a word.
Here is an example by one of their favorite writers Michael Lockwood.

```text
Stands so high
Huge hooves too
Impatiently waits for
Reins and harness
Eager to leave
```

So when the guard recites **Stands so high**, you'll respond **S**, when the guard recites **Huge hooves too**, you'll respond **H**.

Implement the function `front_door_response` that takes a line of the poem as an argument and returns the first letter of that line.

```moonscript
front_door_response 'Stands so high'
-- => "S"
```

## 2. Capitalize a word

Now that you have all the correct letters, all you need to do to get the password for the front door is to correctly capitalize the word.

Implement the function `front_door_password` that accepts a string (the combined letters you found in task 1) and returns it correctly capitalized.

```moonscript
front_door_password 'SHIRE'
-- => "Shire"

front_door_password 'shire'
-- => "Shire"
```

## 3. Get the last letter of a sentence

To determine letters for the back door password, you need to respond with the last letter of the line of the poem that the guard recites to you.
Assume each line passed to the function has no trailing whitespace.

The members of the poetry club are really clever.
The poem mentioned before is also _telestich_, which means that the last letter of each sentence also forms a word:

```text
Stands so high
Huge hooves too
Impatiently waits for
Reins and harness
Eager to leave
```

When the guard recites **Stands so high**, you'll respond **h**, when the guard recites **Huge hooves too**, you'll respond **o**.

Implement the function `back_door_response` that takes a line of the poem as an argument and returns the last letter of that line.

```moonscript
back_door_response 'Stands so high'
-- => "h"
```

## 4. Be polite

To enter the poetry club via the back door, you need to be extra polite.
So to derive the password, this time you need to correctly capitalize the word and add `", please"` at the end.

Implement the function `back_door_password` that accepts a string (the combined letters you found in task 3) and returns the polite version of the capitalized password.

```moonscript
back_door_password 'horse'
-- => "Horse, please"
```

## Source

### Created by

- @glennj