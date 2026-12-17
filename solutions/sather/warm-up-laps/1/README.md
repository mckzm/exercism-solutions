# Warm Up Laps

Welcome to Warm Up Laps on Exercism's Sather Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

A **loop** does the same thing over and over.

```sather
   loop
      ...
   end;
```

On its own that never stops, so something inside has to end it.

## Somewhere to keep count

A loop nearly always needs a variable that changes as it goes.
Make it before the loop starts, so that it keeps its value from one time round to the next:

```sather
   total ::= 0;
```

Inside the loop, `:=` puts the new value back each time:

```sather
   total := total + 5;
```

~~~~exercism/caution
**If the compiler says** `No match for the call INT::is_eq(INT)`

Look for an `=` that should be `:=`.
`is_eq` is Sather's name for `=`, which only asks "are these the same?" and changes nothing.
`:=` is the one that puts a new value in.
~~~~

## until!

`until!` takes a question.
Each time round it is asked, and when the answer is true the loop stops there and then.

```sather
   trips(waiting, per_trip : INT) : INT is
      count ::= 0;
      left ::= waiting;
      loop
         until!(left <= 0);
         left := left - per_trip;
         count := count + 1;
      end;
      return count;
   end;
```

A lift takes `per_trip` people at a time, and `trips` counts how many runs it makes to carry everyone waiting.
For `trips(10, 4)`, `left` goes 10, 6, 2, -2, and the loop ends the first time nobody is left: 3 trips.
Without the `left := left - per_trip` the question would never change its answer and the loop would run forever.

`until!` does not have to be the first line.
Put it where the question makes sense: at the top, the loop may run no times at all; at the bottom, it always runs at least once.

The `!` is part of the name.
Sather marks certain things that way; what the mark means comes later.

## break!

`break!` ends the loop immediately, with no question attached.
It is useful when the reason to stop turns up in the middle of the work.

```sather
   loop
      if doors_open then break!; end;
      ...
   end;
```

`until!` and `break!` only mean anything inside a `loop`.
Neither can be used on its own.

## Instructions

Netball training starts with laps.
The coach makes each lap a little longer than the last: the first is 100 metres, the second 110, the third 120, and so on, ten metres more each time.

All three tasks go in the `WARM_UP_LAPS` class.

## 1. How far in total?

Given a number of laps, work out the total distance.

```sather
WARM_UP_LAPS::distance_run(3)
-- => 330
```

That is 100 + 110 + 120.
Zero laps is zero metres.

## 2. How many laps to cover a distance?

Given a distance in metres, how many laps does it take before the total is at least that far?

```sather
WARM_UP_LAPS::laps_to_reach(330)
-- => 3
WARM_UP_LAPS::laps_to_reach(331)
-- => 4
```

Zero metres needs no laps at all.

## 3. Which lap first gets long?

Given a distance in metres, which is the first lap that is *itself* longer than that?
Lap 1 is 100 metres, lap 2 is 110, and so on.

```sather
WARM_UP_LAPS::first_long_lap(115)
-- => 3
```

Lap 3 is 120 metres, which is the first over 115.

## Source

### Created by

- @keiravillekode