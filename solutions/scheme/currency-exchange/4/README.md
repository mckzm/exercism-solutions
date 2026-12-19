# Currency Exchange

Welcome to Currency Exchange on Exercism's Scheme Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Numbers

### Exact and inexact numbers

Scheme classifies numbers as exact or inexact, rather than as separate integer and floating-point types.

- Integers such as `42` and fractions such as `3/4` are **exact**: they are known precisely.
- Numbers with a decimal point, such as `2.5`, are **inexact** floating-point numbers, which may be approximations.

Integers never overflow.

Dividing one integer by another gives an exact fraction rather than a rounded decimal.

```scheme
(/ 12 4)     ; => 3
(/ 3 4)      ; => 3/4
(+ 1/2 1/3)  ; => 5/6
```

If any argument to an arithmetic procedure is inexact, the result is usually inexact too, even when it is a whole number.

```scheme
(+ 1 2.0)    ; => 3.0
(/ 8.0 2)    ; => 4.0
(+ 0.1 0.2)  ; => 0.30000000000000004
```

`exact` and `inexact` convert a number from one kind to the other.

```scheme
(inexact 3/4)  ; => 0.75
(exact 2.0)    ; => 2
```

### Rounding

Four procedures turn a number into a whole number:

- `floor` rounds down;
- `ceiling` rounds up;
- `truncate` drops the fractional part, rounding towards zero;
- `round` rounds to the nearest whole number, and to the even one when it is exactly halfway.

```scheme
(floor 2.7)     ; => 2.0
(ceiling 2.2)   ; => 3.0
(truncate 2.7)  ; => 2.0
(round 2.5)     ; => 2.0
(round 3.5)     ; => 4.0
(floor 7/2)     ; => 3
```

They keep the exactness of their argument: rounding an inexact number gives an inexact whole number such as `2.0`, not `2`.
To get an exact integer such as `2`, pass the rounded result to `exact`.

### Integer division

`div` divides one number by another and, for a positive divisor, rounds the answer down to a whole number.
`mod` gives the remainder that is left over.

```scheme
(div 17 5)   ; => 3
(mod 17 5)   ; => 2
(div 7.5 2)  ; => 3.0
(mod 7.5 2)  ; => 1.5
```

As the last two examples show, they work with decimals too.

`mod` is never negative, unlike `%` in C, Java and JavaScript: `(mod -7 2)` is `1`, not `-1`.

## Instructions

Your friend Chandler plans to visit exotic countries all around the world.
Sadly, Chandler's math skills are not good.
Chandler is worried about being scammed by currency exchanges during the trip.
Chandler wants you to make a currency calculator.
Here are the specifications for the app.

## 1. Calculate value after exchange

Define the `exchange-money` procedure, which takes two arguments:

1. `budget`: the amount of money you are planning to exchange.
2. `exchange-rate`: the amount of your own currency that equals one unit of the foreign currency.

It returns the value of the exchanged currency.

If your currency is US dollars and you exchange them for euros at a rate of `1.2`, then 1.2 dollars buy 1 euro.

```scheme
(exchange-money 127.5 1.2)
; => 106.25
```

If both arguments are exact, so is the result:

```scheme
(exchange-money 150 4)
; => 75/2
```

## 2. Calculate currency left after an exchange

Define the `get-change` procedure, which takes two arguments:

1. `budget`: the amount of money before the exchange.
2. `exchanging-value`: the amount of money taken from the budget to be exchanged.

It returns the amount of money left from the budget.

```scheme
(get-change 127.5 120)
; => 7.5
```

## 3. Calculate value of bills

Define the `get-value-of-bills` procedure, which takes two arguments:

1. `denomination`: the value of a single bill.
2. `number-of-bills`: the number of bills.

It returns the total value of the bills.

```scheme
(get-value-of-bills 5 128)
; => 640
```

## 4. Calculate number of bills

The exchange booth deals only in cash, in bills of a single denomination.

Define the `get-number-of-bills` procedure, which takes an `amount` and a `denomination`.
It returns the number of whole bills you can receive for that amount: you cannot receive part of a bill.
If the amount is less than one bill, the result is `0`.

The result must be an exact integer, such as `25`, not an inexact one such as `25.0`.

```scheme
(get-number-of-bills 127.5 5)
; => 25
```

## 5. Calculate leftover after exchanging into bills

Define the `get-leftover-of-bills` procedure, which takes an `amount` and a `denomination`.
It returns the amount left over after taking out as many whole bills as possible.
This is how much the booth gets to keep.

```scheme
(get-leftover-of-bills 127.5 20)
; => 7.5
```

## 6. Calculate value after exchange, including the spread

Define the `exchangeable-value` procedure, which takes four arguments: `budget`, `exchange-rate`, `spread` and `denomination`.

The `spread` is the percentage the booth takes as its fee, given as a whole number.
The fee is added to the exchange rate.
For example, suppose 1 euro costs 1.2 dollars and the spread is `10`.
The booth charges an extra 10% of 1.2, which is 0.12.
So 1 euro actually costs 1.32 dollars.

The procedure returns the total value of the bills you receive in the new currency, after the spread is added to the exchange rate.
As in task 4, you receive only whole bills, and the result must be an exact integer.

```scheme
(exchangeable-value 127.25 1.2 10 20)
; => 80

(exchangeable-value 127.25 1.2 10 5)
; => 95
```

## Source

### Created by

- @colinleach