# Stage Directions

Welcome to Stage Directions on Exercism's Sather Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

A Sather program is made of **classes**.
A class is a named box that holds routines, and a **routine** is a named piece of work that produces an answer.

```sather
class GREETER is

   hello : STR is
      return "Hello!";
   end;

end; -- class GREETER
```

Reading that from the top:

- `class GREETER is` opens the box and names it.
  Class names are written in capitals.
- `hello : STR is` starts a routine called `hello` that produces a `STR` — a piece of text, called a *string*.
  The `: STR` is a promise about what kind of answer comes back.
- `return "Hello!";` hands back the answer.
  Text is written between double quotes.
- `end;` closes the routine, and the second `end;` closes the class.

Everything after `--` on a line is a **comment**.
Sather ignores it; it is there for people.

```sather
-- This line is for the reader, not the computer.
```

To use a routine from somewhere else, write the class name, two colons, and the routine name:

```sather
GREETER::hello        -- this is "Hello!"
```

Inside the same class, the class name can be left off:

```sather
class GREETER is

   hello : STR is
      return "Hello!";
   end;

   greeting_again : STR is
      return hello;      -- calls the routine just above
   end;

end; -- class GREETER
```

A routine that takes no arguments is called without brackets — `hello`, not `hello()`.

## Instructions

You are calling the cues for your school's production.
The stage manager wants the standard lines written down, so that anyone can run the desk.

You have four tasks, all in the `STAGE_DIRECTIONS` class.

## 1. Announce the start

Return the line that opens the show.

```sather
STAGE_DIRECTIONS::opening_line
-- => "The curtain rises."
```

## 2. Announce the interval

Return the line called at half time.

```sather
STAGE_DIRECTIONS::interval_line
-- => "Interval. Fifteen minutes."
```

## 3. Announce the end

Return the line that closes the show.

```sather
STAGE_DIRECTIONS::closing_line
-- => "The curtain falls."
```

## 4. Call the final cue

The final cue is the same line as the one that closes the show.
Rather than writing the text out a second time, call the routine you already wrote.

```sather
STAGE_DIRECTIONS::final_cue
-- => "The curtain falls."
```

## Source

### Created by

- @keiravillekode