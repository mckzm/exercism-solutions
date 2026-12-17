# Casting Call

Welcome to Casting Call on Exercism's Sather Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

A **conditional** picks between two courses of action depending on whether something is true.

```sather
   kettle(celsius : INT) : STR is
      if celsius >= 100 then
         return "Boiling";
      else
         return "Not yet";
      end;
   end;
```

Reading that: `if`, then a question that answers `true` or `false`, then `then`.
The lines after `then` run when the answer is true, and the lines after `else` run when it is false.
`end;` closes the whole thing.

## More than two ways

`elsif` adds another question, asked only when the ones above it came out false.

```sather
   postage(grams : INT) : INT is
      if grams <= 100 then
         return 120;
      elsif grams <= 500 then
         return 300;
      else
         return 750;
      end;
   end;
```

The order matters.
A 50 gram letter is caught by the first question and never reaches the second, even though `50 <= 500` is also true.
Swap the two questions and every parcel up to 500 grams is charged 300, letters included.
Asking the questions in the wrong order is the usual way to get this wrong.

It is spelled `elsif` — not `elseif`, and not `else if`.

## Leaving out the else

`else` may be left off when there is nothing to do in that case.

```sather
   if late then
      apologise;
   end;
```

A routine that must return something needs every path to return, so in this exercise every `if` keeps its `else`.

## Instructions

Auditions for the school play are over, and the director needs the decisions written down.

All four tasks go in the `CASTING_CALL` class.

## 1. The verdict

Every performer is scored out of ten.
Eight or more and they are cast; five to seven and they are recalled; below five they are thanked.

```sather
CASTING_CALL::audition_outcome(8)
-- => "Cast"
CASTING_CALL::audition_outcome(6)
-- => "Recalled"
CASTING_CALL::audition_outcome(2)
-- => "Thank you"
```

## 2. Which group?

Performers under 13 are Juniors.
From 13 to 15 they are Middles.
Sixteen and over, Seniors.

```sather
CASTING_CALL::age_group(13)
-- => "Middles"
```

## 3. When to come back

Juniors are recalled at four o'clock, Middles at five, and everybody else at six.

```sather
CASTING_CALL::callback_time("Middles")
-- => "5pm"
```

The argument is the name of a group, spelled exactly as task 2 spells it.

## 4. What to write on the sheet

Somebody who scored eight or more and can sing is a `"Lead"`.
Eight or more without singing is `"Speaking part"`.
Anybody else is `"Chorus"`.

```sather
CASTING_CALL::casting_note(9, true)
-- => "Lead"
CASTING_CALL::casting_note(9, false)
-- => "Speaking part"
CASTING_CALL::casting_note(4, true)
-- => "Chorus"
```

## Source

### Created by

- @keiravillekode