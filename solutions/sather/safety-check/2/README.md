# Safety Check

Welcome to Safety Check on Exercism's Sather Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

Some questions have only two answers: yes or no.
Sather's type for such an answer is `BOOL`, and the two answers are written `true` and `false`.

```sather
   ready : BOOL is
      return true;
   end;
```

## Comparing

Comparing two numbers gives a `BOOL`.

| Operator | Asks |
| --- | --- |
| `=` | are they the same? |
| `/=` | are they different? |
| `<` | is the left one smaller? |
| `<=` | smaller, or the same? |
| `>` | is the left one bigger? |
| `>=` | bigger, or the same? |

```sather
   overdue(days_out : INT) : BOOL is
      return days_out > 21;
   end;
```

`=` compares; it doesn't change anything.

## Combining

Three operators build bigger questions out of smaller ones.

`and` is true when **both** sides are true.

```sather
has_card and paid_up
```

`or` is true when **either** side is true, or both.

```sather
on_shelf or on_order
```

`~` flips an answer over: it turns true into false and false into true.

```sather
~ready       -- true exactly when ready is false
```

`and` and `or` go between two answers; `~` goes in front of one.

## Instructions

Nobody gets on the trapeze at the circus until the safety checks pass.
You are writing the checks down, so that the same rules apply to everybody.

All five tasks go in the `SAFETY_CHECK` class.

## 1. Is the mat ready?

The mat is ready only when it is both down and clean.

```sather
SAFETY_CHECK::mat_ready(true, false)
-- => false
```

## 2. Is there something to land on?

There has to be a mat below, or a net below.
Either will do, and having both is fine.

```sather
SAFETY_CHECK::something_below(false, true)
-- => true
```

## 3. Who still needs the briefing?

Anybody who has not been briefed needs the briefing.

```sather
SAFETY_CHECK::needs_briefing(false)
-- => true
```

## 4. Is this performer old enough?

Trapeze is for performers of 13 and over.

```sather
SAFETY_CHECK::old_enough(13)
-- => true
```

## 5. Put it all together

A performer is cleared for the trapeze when they are old enough, they have been briefed, and the mat is ready.

```sather
SAFETY_CHECK::cleared(14, true, true, true)
-- => true
```

The four arguments are the age, whether they have been briefed, whether the mat is down, and whether the mat is clean.

## Source

### Created by

- @keiravillekode