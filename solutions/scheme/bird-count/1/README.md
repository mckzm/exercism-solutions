# Bird Count

Welcome to Bird Count on Exercism's Scheme Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Recursion

A recursive procedure is one that calls itself.
Scheme has no `for` or `while` loop, so repetition is usually done with recursion.

### Base cases and recursive cases

Every recursive procedure needs:

- a **base case**, which returns an answer directly, without calling the procedure again;
- a **recursive case**, which calls the procedure again on a smaller problem, one step closer to the base case.

For a list, the base case is usually the empty list, and the recursive case works on the rest of the list, `(cdr lst)`.

```scheme
(define (my-length lst)
  (if (null? lst)
      0                              ; base case: the empty list
      (+ 1 (my-length (cdr lst)))))  ; recursive case: the rest of the list

(my-length '(4 5 6))  ; => 3
```

Each call works on a shorter list, so eventually the list is empty and the recursion stops.

`(my-length '(4 5 6))` unfolds like this:

```scheme
(my-length '(4 5 6))
(+ 1 (my-length '(5 6)))
(+ 1 (+ 1 (my-length '(6))))
(+ 1 (+ 1 (+ 1 (my-length '()))))
(+ 1 (+ 1 (+ 1 0)))
3
```

A procedure that searches a list can stop early, so it may need more than one base case.
For example, a procedure that looks for a number can return `#t` as soon as it finds it, and return `#f` only when it reaches the empty list.
`cond` handles several cases like this well.

### Building a list

To return a new list, `cons` each new element onto the result of the recursive call.
The base case returns `'()`, which ends the new list.

```scheme
(define (double-all lst)
  (if (null? lst)
      '()
      (cons (* 2 (car lst))
            (double-all (cdr lst)))))

(double-all '(1 2 3))  ; => (2 4 6)
```

### When recursion goes wrong

A recursive procedure must always move towards a base case.

If the base case is missing, a procedure over a list usually ends with an error when it applies `car` or `cdr` to the empty list.

## Instructions

You are an avid bird watcher who keeps track of how many birds have visited your garden each day.

You have decided to take your bird watching to a new level, and write some tools to help you track and process the data.

You store the data as a list of integers.
The first number in the list is the number of birds that visited your garden today, the second is the number yesterday, and so on.

Tasks 1 and 2 need only the front of the list.
Tasks 3 to 6 need to look further along the list, so write them with recursion.

## 1. Check how many birds visited today

Define the `today` procedure, which takes a list of daily bird counts, `birds`, and returns today's count.
If the list is empty, it returns `#f`.

```scheme
(today '(2 5 1))
; => 2
```

## 2. Increment today's count

Define the `increment-day-count` procedure, which takes a list of daily bird counts, `birds`, and returns the list with today's count increased by 1.
If the list is empty, it returns the list `(1)`.

```scheme
(increment-day-count '(4 0 2))
; => (5 0 2)
```

## 3. Check if there was a day with no visiting birds

Define the `has-day-without-birds?` predicate, which takes a list of daily bird counts, `birds`.
It returns `#t` if there was at least one day when no birds visited the garden, and `#f` otherwise.

```scheme
(has-day-without-birds? '(2 0 4))
; => #t

(has-day-without-birds? '(3 8 1 5))
; => #f
```

## 4. Calculate the total number of visiting birds

Define the `total` procedure, which takes a list of daily bird counts, `birds`, and returns the total number of birds that have visited your garden since you started counting.

```scheme
(total '(4 0 9 0 5))
; => 18
```

## 5. Calculate the number of busy days

Some days are busier than others.
A busy day is one when five or more birds visited your garden.

Define the `busy-days` procedure, which takes a list of daily bird counts, `birds`, and returns the number of busy days.

```scheme
(busy-days '(4 5 0 0 6))
; => 2
```

## 6. Fix the counts

You find out that your bird counter has been missing one bird every day.

Define the `fix-counts` procedure, which takes a list of daily bird counts, `birds`, and returns a new list with every count increased by 1.

```scheme
(fix-counts '(4 0 9))
; => (5 1 10)
```

## Source

### Created by

- @colinleach