# Log Levels

Welcome to Log Levels on Exercism's Scheme Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Strings

A string is a sequence of characters, written between double quotes:

```scheme
"Hello, World!"  ; => "Hello, World!"
""               ; => "", the empty string
```

Inside a string, a backslash starts an *escape*, which stands for one character:

- `\"` is a double quote;
- `\\` is a backslash;
- `\n` is a newline.

Each escape counts as a single character.

### Length and substrings

`string-length` returns the number of characters in a string.

```scheme
(string-length "Hello")  ; => 5
(string-length "")       ; => 0
```

Positions in a string, called *indexes*, count from 0.

`substring` takes a string, a start index and an end index, and returns the characters from the start up to, *but not including*, the end:

```scheme
(substring "Hello, World!" 0 5)   ; => "Hello"
(substring "Hello, World!" 7 12)  ; => "World"
```

So the length of the result is the end index minus the start index, and the end can be at most the length of the string.
To take the rest of a string from some index, use `string-length` as the end index.

```scheme
(define s "Hello, World!")

(substring s 7 (string-length s))  ; => "World!"
```

### Joining strings

`string-append` joins any number of strings into a new one:

```scheme
(string-append "Hello" ", " "World")  ; => "Hello, World"
```

Every argument must be a string.
None of these procedures changes a string: each returns a new one.

### Comparing strings

`string=?` tests whether strings have the same characters, in the same order, and `string<?` whether they are in dictionary order.

```scheme
(string=? "abc" "abc")       ; => #t
(string=? "abc" "ABC")       ; => #f
(string<? "apple" "banana")  ; => #t
```

The uppercase letters `A` to `Z` all come before the lowercase `a` to `z`, so `(string<? "Zebra" "apple")` is `#t`.

The numeric comparisons such as `=` work only on numbers, not strings.

### Changing case

`string-upcase` and `string-downcase` return a copy of a string in uppercase or lowercase:

```scheme
(string-upcase "Hello")    ; => "HELLO"
(string-downcase "HeLLo")  ; => "hello"
```

### Numbers and strings

`number->string` writes a number as a string, and `string->number` reads one, returning `#f` if the string is not a number:

```scheme
(number->string 42)       ; => "42"
(string->number "3.5")    ; => 3.5
(string->number "hello")  ; => #f
```

## Instructions

In this exercise you will be processing lines from a log file.

Each log line is a string formatted as follows: `"[<LEVEL>]: <MESSAGE>"`.
There is always exactly one space after the colon, and the message runs to the end of the line.

There are three log levels:

- `INFO`
- `WARNING`
- `ERROR`

All strings in this exercise are in English, and use only [ASCII][wiki-ascii] characters.

## 1. Get the log level from a log line

Define the `log-level` procedure, which takes a log line, `line`, and returns its log level, in uppercase as in the line:

```scheme
(log-level "[ERROR]: Invalid operation")
; => "ERROR"
```

## 2. Get the message from a log line

Define the `message` procedure, which takes a log line, `line`, and returns its message:

```scheme
(message "[ERROR]: Invalid operation")
; => "Invalid operation"
```

The message can contain any characters, including more colons.

## 3. Reformat a log line

Define the `reformat` procedure, which takes a log line, `line`, and returns it with the message first and the log level after it, in lowercase and in parentheses:

```scheme
(reformat "[INFO]: Operation completed")
; => "Operation completed (info)"
```

## 4. Convert to the short format

Another program reads logs in a shorter format, with a number in place of the log level, then a colon, then the message.
There is no space after the colon.

| Level     | Number |
| --------- | ------ |
| `INFO`    | 1      |
| `WARNING` | 2      |
| `ERROR`   | 3      |

The number is always a single digit.

Define the `short-format` procedure, which takes a log line, `line`, and returns it in the short format:

```scheme
(short-format "[ERROR]: Invalid operation")
; => "3:Invalid operation"
```

## 5. Convert back to the long format

Define the `long-format` procedure, which takes a log line in the short format, `short-line`, and returns it in the original format:

```scheme
(long-format "2:Disk almost full")
; => "[WARNING]: Disk almost full"
```

[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII

## Source

### Created by

- @colinleach