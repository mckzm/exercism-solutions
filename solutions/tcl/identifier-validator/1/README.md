# Identifier Validator

Welcome to Identifier Validator on Exercism's Tcl Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## String Comparison

Tcl provides dedicated string operators inside `expr` as well as subcommands under `string` for case-insensitive matching, prefix checks, and character-class validation.

### String Operators in `expr`

Inside braced `expr {...}` expressions, always use Tcl's string comparison operators (`eq`, `ne`, `lt`, `gt`, `le`, `ge`) rather than numeric operators (`==`, `!=`, `<`, `>`, `<=`, `>=`) when comparing text:

```tcl
set role "admin"

puts [expr {$role eq "admin"}]
# => 1

puts [expr {"08" eq "8"}]
# => 0

puts [expr {"apple" lt "banana"}]
# => 1
```

Numeric operators like `==` attempt numeric comparison first, so `expr {"08" == "8"}` evaluates to `1`, whereas `eq` compares exact character sequences.
Ordering operators (`lt`, `gt`, `le`, `ge`) compare strings lexicographically by Unicode codepoint value.

### Comparing Strings (`string equal`, `string compare`)

When you need case-insensitive comparison or prefix comparison up to a fixed character count, use `string equal` or `string compare`:

- `string equal ?-nocase? ?-length n? s1 s2` returns `1` if the strings match and `0` otherwise.
- `string compare ?-nocase? ?-length n? s1 s2` returns `-1` if `s1` is lexicographically less than `s2`, `0` if they are equal, and `1` if `s1` is lexicographically greater than `s2` (by Unicode codepoint order unless `-nocase` is given).

```tcl
puts [string equal -nocase "TclSH" "tclsh"]
# => 1

puts [string equal -length 4 "env_prod" "env_dev"]
# => 1

puts [string compare "Beta" "alpha"]
# => -1

puts [string compare -nocase "Beta" "alpha"]
# => 1
```

### Validating Character Classes (`string is`)

`string is <class> ?-strict? ?-failindex varName? $str` returns `1` if every character in `$str` belongs to `<class>`, and `0` otherwise.
Always pass `-strict` when empty strings (`""`) should return `0`:

- `alpha`: Unicode letters
- `digit`: Unicode decimal digits
- `alnum`: Unicode letters or digits
- `wordchar`: Unicode letters, digits, or connector punctuation such as `_`
- `space`: Unicode whitespace characters
- `ascii`: 7-bit ASCII characters (`U+0000` through `U+007F`)

If you pass `-failindex` with a variable **name** (without `$`), Tcl stores the zero-based index of the first invalid character in `varName` whenever `string is` returns `0` (and leaves `varName` untouched when it returns `1`):

```tcl
puts [string is wordchar -strict "user_id_2"]
# => 1

puts [string is alnum -strict -failindex badIdx "id-42"]
# => 0

puts $badIdx
# => 2
```

## Instructions

You are building validation helpers for an internal schema registry.
Before field and service names are stored, the registry checks exact revision tokens, verifies namespace sort bounds, flags reserved prefixes, orders identifiers case-insensitively, and validates character rules.

You have six tasks to implement.

## 1. Match an exact token

Define the `isExactToken` procedure that takes `candidate` and `expected` strings.
Return `1` if `candidate` is non-empty and matches `expected` character for character, or `0` otherwise.

Numeric-looking strings with different text representations (such as `"08"` and `"8"`) must be treated as distinct tokens.

```tcl
isExactToken "schema_v2" "schema_v2"
# => 1

isExactToken "08" "8"
# => 0

isExactToken "" ""
# => 0
```

## 2. Check lexicographical bounds

Define the `inRange` procedure that takes `ident`, `lowerBound`, and `upperBound`.
Return `1` if `ident` falls inclusively between `lowerBound` and `upperBound` in Unicode codepoint order, or `0` otherwise.

```tcl
inRange "field_m" "field_a" "field_z"
# => 1

inRange "Field_m" "field_a" "field_z"
# => 0
```

## 3. Detect a reserved prefix

Define the `hasReservedPrefix` procedure that takes `ident` and `prefix`.
Return `1` if `prefix` is non-empty and `ident` begins with `prefix` (ignoring case), or `0` otherwise.

```tcl
hasReservedPrefix "SYS_Config" "sys_"
# => 1

hasReservedPrefix "app_sys_table" "sys_"
# => 0

hasReservedPrefix "sys_table" ""
# => 0
```

## 4. Order two identifiers case-insensitively

Define the `compareIdentifiers` procedure that takes `first` and `second`.
Compare them case-insensitively and return `-1` if `first` precedes `second`, `0` if they match, and `1` if `first` follows `second`.

```tcl
compareIdentifiers "User_Profile" "user_profile"
# => 0

compareIdentifiers "Alpha" "beta"
# => -1

compareIdentifiers "Beta" "alpha"
# => 1
```

## 5. Validate an ASCII identifier

Define the `isValidIdentifier` procedure that takes `ident` and returns `1` if it satisfies all of the following rules, or `0` otherwise:

- It is not empty.
- Every character is 7-bit ASCII.
- Its first character is an alphabetic letter.
- Every character is a word character (a letter, digit, or underscore).

```tcl
isValidIdentifier "user_id_2"
# => 1

isValidIdentifier "2nd_field"
# => 0

isValidIdentifier "caf\u00e9_id"
# => 0
```

## 6. Locate the first invalid word character

Define the `firstNonWordIndex` procedure that takes `text` and checks whether it is a non-empty sequence of Unicode word characters.
Return `-1` if `text` is valid, or the zero-based codepoint index of the first character that fails validation (returning `0` when `text` is empty).

```tcl
firstNonWordIndex "na\u00efve_2"
# => -1

firstNonWordIndex "user-name_1"
# => 4

firstNonWordIndex ""
# => 0
```

## Source

### Created by

- @glennj