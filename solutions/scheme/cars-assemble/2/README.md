# Cars, Assemble!

Welcome to Cars, Assemble! on Exercism's Scheme Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Conditionals

### Comparing numbers

The procedures `=`, `<`, `>`, `<=` and `>=` compare numbers, and return `#t` or `#f`.

```scheme
(= 2 2)   ; => #t
(< 1 2)   ; => #t
(>= 4 3)  ; => #t
```

They take any number of arguments, and check every neighboring pair, which makes a range check short:

```scheme
(<= 1 2 3)  ; => #t, because 1 <= 2 and 2 <= 3
(< 1 3 2)   ; => #f
```

There is no "not equal" procedure: use `(not (= a b))`.

### `if`

`if` chooses between two expressions.

```scheme
(if test consequent alternative)
```

If `test` is true, `if` returns the value of `consequent`; otherwise it returns the value of `alternative`.
As with `and` and `or`, only `#f` counts as false.

```scheme
(if (> 3 2) 10 20)  ; => 10
```

Unlike `if` statements in many languages, a Scheme `if` is an expression with a value: like `test ? a : b` in C or JavaScript, or `a if test else b` in Python.

It can be used anywhere a value is needed:

```scheme
(* 5 (if (even? 5) 2 1))  ; => 5, because 5 is odd
```

### `cond`

`cond` tests a series of conditions in turn, which is clearer than nesting `if` expressions.

```scheme
(define (sign n)
  (cond ((< n 0) -1)
        ((= n 0) 0)
        (else 1)))

(sign -5)  ; => -1
(sign 0)   ; => 0
```

Each clause is wrapped in its own parentheses, and holds a test and an expression.

Note the double parentheses at the start of each clause: the outer pair holds the clause, and the inner pair is the test, such as `(< n 0)`.

`cond` returns the value from the first clause whose test is true, and ignores the rest.
The `else` clause at the end catches everything that no earlier test matched.

Because the first match wins, the order of the clauses matters, and each test can assume that the earlier ones were false.

## Instructions

In this exercise, you will write code to analyze the production of an assembly line in a car factory.
The assembly line's speed can range from `0` (off) to `10` (maximum).

At its lowest speed (`1`), it produces `221` cars each hour.
Production increases linearly with the speed, so at speed `4` it produces `4 * 221 = 884` cars each hour.
However, higher speeds make it more likely that faulty cars are produced, and these have to be thrown away.

You have three tasks.
Each procedure takes one argument, `speed`: the speed of the assembly line, as an integer from `0` to `10`.

## 1. Calculate the success rate

Define the `success-rate` procedure, which returns the proportion of cars produced at the given speed that work, as a decimal such as `0.9`.
This table shows how the speed affects the success rate:

| Speed      | Success rate |
| ---------- | ------------ |
| `0`        | `0.0`        |
| `1` to `4` | `1.0`        |
| `5` to `8` | `0.9`        |
| `9`        | `0.8`        |
| `10`       | `0.77`       |

```scheme
(success-rate 10)
; => 0.77
```

## 2. Calculate the production rate per hour

Define the `production-rate-per-hour` procedure, which returns the number of working cars produced each hour at the given speed.
Take the success rate into account.

```scheme
(production-rate-per-hour 6)
; => 1193.4
```

The result can have a fractional part, as here.

## 3. Calculate the number of working items produced per minute

Define the `working-items-per-minute` procedure, which returns the average number of working cars produced each minute at the given speed.

```scheme
(working-items-per-minute 6)
; => 19.89
```

As in task 2, the result can have a fractional part.

## Source

### Created by

- @colinleach