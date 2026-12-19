# Tracks on Tracks on Tracks

Welcome to Tracks on Tracks on Tracks on Exercism's Scheme Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Lists

### Making lists

A list holds any number of values, in order.

`list` returns a list of its arguments:

```scheme
(list 1 2 3)              ; => (1 2 3)
(list 1 (+ 1 1) "three")  ; => (1 2 "three")
```

Text in double quotes, such as `"three"`, is a *string*.
Strings get a concept of their own later; here they are just values to put in a list.

A quote mark `'` before a list writes it out literally, as data, without evaluating anything inside it:

```scheme
'(1 2 3)    ; => (1 2 3)
'("a" "b")  ; => ("a" "b")
```

Without the quote, `(1 2 3)` would try to call the number `1` as a procedure, which is an error.

The empty list is written `'()`, also with a quote mark.

### Building up and taking apart

`cons` returns a new list with one element added to the front.
The original list is unchanged.

```scheme
(define nums '(1 2 3))

(cons 0 nums)  ; => (0 1 2 3)
nums           ; => (1 2 3)
```

`car` returns the first element of a list, and `cdr` returns the rest of the list after the first element.
The names are historical; think of them as "first" and "rest".

```scheme
(car '(1 2 3))  ; => 1
(cdr '(1 2 3))  ; => (2 3)
(cdr '(3))      ; => ()
```

The empty list has neither, so `(car '())` is an error.
`null?` tests whether a list is empty.

```scheme
(null? '())   ; => #t
(null? '(1))  ; => #f
```

### Procedures on lists

`length` counts the elements, and `reverse` reverses their order.

```scheme
(length '(1 2 3))   ; => 3
(reverse '(1 2 3))  ; => (3 2 1)
```

`member` looks for a value in a list.
If it finds it, it returns the rest of the list, starting at that value; otherwise it returns `#f`.

```scheme
(member 2 '(1 2 3))  ; => (2 3)
(member 5 '(1 2 3))  ; => #f
```

A non-empty list counts as true, so the result of `member` can be used directly as a test in `if` or `cond`.
To return exactly `#t` or `#f`, use `member` as the test of an `if`.

## Instructions

In this exercise, you will be writing code to keep track of a list of programming languages you want to learn on Exercism.

You have eight tasks, which all involve lists.
Each language is a string, such as `"Scheme"`.

## 1. Define a new list

To keep track of the languages you want to learn, you will need a new, empty list.
Define `new-list` as an empty list.

```scheme
new-list
; => ()
```

## 2. Define an existing list

You already have a piece of paper listing the languages you want to learn: Scheme, Clojure and Haskell.
Define `existing-list` as a list of these three languages, in that order.

```scheme
existing-list
; => ("Scheme" "Clojure" "Haskell")
```

## 3. Add a new language to a list

As you explore Exercism and find more interesting languages, you want to add them to your list.
Define the `add-language` procedure, which takes a `language` and a list of `languages`, and returns the list with the language added to the front.

```scheme
(add-language "TypeScript" '("JavaScript" "CoffeeScript"))
; => ("TypeScript" "JavaScript" "CoffeeScript")
```

## 4. Check the language last added

The language you added most recently is at the front of the list.
Define the `first-language` procedure, which takes a list of `languages` and returns the first one.
The list will always have at least one language.

```scheme
(first-language '("Haskell" "Python"))
; => "Haskell"
```

## 5. Remove the first language from the list

Sometimes you change your mind about the language you added last.
Define the `remove-language` procedure, which takes a list of `languages` and returns the list without its first language.
The list will always have at least one language.

```scheme
(remove-language '("Common Lisp" "Racket" "Scheme"))
; => ("Racket" "Scheme")
```

## 6. Count the languages in the list

Counting the languages one by one is inconvenient.
Define the `count-languages` procedure, which takes a list of `languages` and returns how many there are.

```scheme
(count-languages '("C#" "Racket" "Rust" "Ruby"))
; => 4
```

## 7. Reverse the list

At some point, you realize that your list is actually ordered backwards!
Define the `reverse-list` procedure, which takes a list of `languages` and returns it in the opposite order.

```scheme
(reverse-list '("Prolog" "C" "Idris" "Assembly"))
; => ("Assembly" "Idris" "C" "Prolog")
```

## 8. Check whether you are learning a language

Define the `learning?` predicate, which takes a `language` and a list of `languages`.
It returns `#t` if the language is in the list, and `#f` if it is not.

```scheme
(learning? "Clojure" '("Scheme" "Clojure" "Haskell"))
; => #t

(learning? "Cobol" '("Scheme" "Clojure" "Haskell"))
; => #f
```

## Source

### Created by

- @colinleach