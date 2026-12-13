# Template Escaper

Welcome to Template Escaper on Exercism's Tcl Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Quoting and Substitution

In Tcl, braces (`{}`) and double quotes (`""`) are not string-literal delimiters like in many other languages -- they are **grouping** mechanisms.
Both group multiple words (including spaces and newlines) into a single argument, but they differ in whether Tcl performs **substitution** on the contents.

### Braces (`{}`): Literal Grouping

Braces prevent all variable, command, and backslash substitutions inside them.
Use braces when you want text to be passed literally, or when passing code blocks and expressions whose evaluation should be deferred.

```tcl
set name "Ada"
puts {Hello, $name! [string length $name]}
# => Hello, $name! [string length $name]
```

### Double Quotes (`""`): Grouping with Substitution

Double quotes group words into a single argument while allowing variable (`$`), command (`[...]`), and backslash (`\`) substitutions.

```tcl
set name "Ada"
puts "Hello, $name! Your name has [string length $name] letters."
# => Hello, Ada! Your name has 3 letters.
```

Here, `string length` returns the number of characters in `$name`.

### Variable Substitution (`$`)

A `$` followed by a variable name substitutes the variable's value.
Wrap the variable name in braces (`${name}`) when it is immediately followed by letters, digits, or underscores that would otherwise be parsed as part of the name.

```tcl
set item "file"
puts "$item_backup.txt"
# => can't read "item_backup": no such variable
puts "${item}_backup.txt"
# => file_backup.txt
```

### Command Substitution (`[...]`)

Square brackets `[...]` execute the enclosed Tcl script and substitute its return value into the surrounding word.

```tcl
set greeting "hello"
puts "Upper: [string toupper $greeting]"
# => Upper: HELLO
```

Here, `string toupper` returns an uppercase copy of `$greeting`.

### Backslash Escaping (`\`)

Use a backslash `\` to treat special characters (`$`, `[`, `"`, `\`) literally inside double quotes or unquoted words, or to insert control characters such as `\n` (newline) and `\t` (tab).

```tcl
set price 10
puts "Cost: \$$price\nStatus: \[ok\]"
# => Cost: $10
# => Status: [ok]
```

## Instructions

You are building a template formatter and documentation helper for a developer CLI tool.
Depending on the situation, your formatter must either preserve placeholder syntax literally or evaluate variables, commands, and escape sequences into a final string.

You have five tasks to implement.

## 1. Return a literal placeholder template

Define the `literalTemplate` procedure that takes no arguments and returns the exact template text `Hello, $user! Run [status] for details.` without substituting `$user` or `[status]`.

```tcl
literalTemplate
# => Hello, $user! Run [status] for details.
```

## 2. Format a personalized greeting

Define the `formatGreeting` procedure that takes a `name` argument and returns `Hello, <name>! Your name has <length> characters.` (always using plural `characters`).

```tcl
formatGreeting "Ada"
# => Hello, Ada! Your name has 3 characters.
```

## 3. Build a backup filename

Define the `backupFilename` procedure that takes a `prefix` argument and returns `<prefix>_backup.txt`.

```tcl
backupFilename "config"
# => config_backup.txt
```

## 4. Format a two-line receipt

Define the `formatReceipt` procedure that takes an `item` and a `price`, and returns a two-line receipt where:

- The first line is `Item: "<item>"` with literal double quotes around the item name.
- The second line starts with `Cost:` followed by a tab character (`\t`), a literal dollar sign (`$`), the price, a space, and a literal `[paid]` tag (with no trailing newline).

```tcl
formatReceipt "Widget" 12
# => Item: "Widget"
# => Cost:	$12 [paid]
```

## 5. Format an uppercase badge

Define the `formatBadge` procedure that takes a `label` argument and returns the uppercased label wrapped in literal square brackets.

```tcl
formatBadge "urgent"
# => [URGENT]
```

## Source

### Created by

- @glennj