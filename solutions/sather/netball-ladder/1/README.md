# Netball Ladder

Welcome to Netball Ladder on Exercism's Sather Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

`INT` is Sather's type for whole numbers: `0`, `7`, `-3`.
A routine that answers with a whole number says so after the colon, the same way a routine answering with text says `STR`.

```sather
   patients : INT is
      return 42;
   end;
```

Routines can take **arguments** — values handed in when the routine is called.
Each argument is named and given a type, in brackets after the routine name:

```sather
   dose(kilos : INT, per_kilo : INT) : INT is
      return kilos * per_kilo;
   end;
```

When two arguments have the same type you may name them together:

```sather
   dose(kilos, per_kilo : INT) : INT is
```

Call it by putting the values in brackets:

```sather
VET::dose(4, 3)     -- this is 12
```

The five arithmetic operators are `+`, `-`, `*`, `/` and `%`.

`/` on two `INT`s is **integer division**: it throws away any remainder rather than giving a fraction.

```sather
7 / 2      -- 3, not 3.5
```

`%` gives what is left over from that division.

```sather
7 % 2      -- 1
```

The two go together: `7` is `3` lots of `2` with `1` left over.

## How big an INT can be

An `INT` holds whole numbers from `INT::minval` to `INT::maxval`:

```sather
INT::minval      -- -2147483648
INT::maxval      -- 2147483647
```

That is a little over two billion either way.
A calculation that goes past either end is an error, and the program stops with "Integer overflow".

## Keeping a value

A routine can work something out, keep it under a name, and use it later.
That name is a **variable**, and `::=` makes one:

```sather
   weekly_dose(kilos, per_kilo : INT) : INT is
      daily ::= kilos * per_kilo;
      return daily * 7;
   end;
```

`daily` holds the answer to `kilos * per_kilo`.
Sather works out from that value that `daily` is an `INT`, so the type does not need writing.
A variable lasts until the end of the routine it was made in.

`:=` puts a new value into a variable that already exists:

```sather
   tablets ::= 20;
   tablets := tablets - 3;     -- tablets is now 17
```

Read the second line right to left: take what `tablets` is now, take away 3, and put the answer back into `tablets`.

~~~~exercism/caution
**If the compiler says** `No match for the internal call VET::tablets(INT)`

The first time you use a variable, it needs `::=`, with two colons.
Without them, Sather doesn't know `tablets` is a new variable, so it looks for a routine called `tablets` and can't find one.
(`VET` is the name of your class.)
~~~~

Variables work the same way for any type: `name ::= "Rex";` makes a `STR`.

A few words belong to Sather and cannot be used as names.
The one most often tried is `result`, which Sather keeps for talking about a routine's answer.

## Instructions

Your netball club needs its ladder worked out after each round.

All four tasks go in the `NETBALL_LADDER` class.

## 1. Ladder points

A win is worth 4 points and a draw 2.
Losses are worth nothing.

```sather
NETBALL_LADDER::ladder_points(3, 1)
-- => 14
```

## 2. Goal difference

Goals scored minus goals let in.
It may be negative.

```sather
NETBALL_LADDER::goal_difference(180, 205)
-- => -25
```

## 3. Whole quarters played

A quarter is 15 minutes.
Given a number of minutes, how many whole quarters is that?

```sather
NETBALL_LADDER::whole_quarters(38)
-- => 2
```

## 4. Minutes into the quarter

Given the same number of minutes, how far into the current quarter are we?

```sather
NETBALL_LADDER::minutes_into_quarter(38)
-- => 8
```

## Source

### Created by

- @keiravillekode