# Scratchpad

Welcome to Scratchpad on Exercism's Tcl Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Variables

In Tcl, variables are untyped bindings from a name to a value.
A variable does not have a fixed type and can be rebound to any value at any time:

```tcl
set value "hello"
set value 42
```

### Value (`$var`) vs. Variable Name (`var`)

A key distinction in Tcl is whether a command expects a **value** or a **variable name**.
Prefixing a name with `$` substitutes the variable's value before the command runs.
Omitting `$` passes the variable's name so the command can read, modify, or remove the binding itself:

```tcl
set greeting "Hello"
puts $greeting
# => Hello
```

Here, `set` receives the variable name `greeting`, while `puts` receives the substituted value `"Hello"`.
As you proceed through the lessons, you will encounter many Tcl commands that require a variable name as an argument.

### Reading and Writing with `set`

Called with two arguments, `set varName value` creates or updates a variable and returns the new value.
Called with one argument, `set varName` returns the variable's current value, which also lets you look up a variable whose name is stored in another variable:

```tcl
set role_admin "full access"
set role_guest "read only"

set key "role_guest"
puts [set $key]
# => read only

set suffix "admin"
set key "role_$suffix"
puts [set $key]
# => full access
```

### Appending In Place (`append`)

Use `append` to concatenate one or more strings onto an existing variable's value in place, or create the variable if it does not yet exist:

```tcl
set log "start"
append log " -> step1" " -> done"
puts $log
# => start -> step1 -> done
```

Notice that `append` takes the variable name (`log`), not `$log`.
It updates the variable's bound value in place and returns the new string.

### Removing Variables (`unset`)

Use `unset` to delete one or more variables by name.
Pass `-nocomplain` when the variable might not exist so `unset` succeeds without raising an error:

```tcl
set temp "draft"
unset temp
unset -nocomplain temp missing_var
```

### Read-Only Variables in Tcl 9 (`const`)

Variables created with `set` or `append` can be reassigned or deleted at any time.
When a binding should stay fixed for the lifetime of its procedure or script, Tcl 9 provides `const`:

```tcl
const MAX_RETRIES 3
puts $MAX_RETRIES
# => 3
```

Any attempt to `set`, `append`, or `unset` a constant raises an error.

## Instructions

You are building helper procedures for a developer scratchpad utility that formats short notes, assembles summary lines, looks up display presets, and cleans up temporary state.

You have four tasks to implement.

## 1. Format a labeled note

Define the `formatLabel` procedure that takes a `text` argument, binds a read-only constant `tag` to `"NOTE"` using `const`, and returns the formatted string `"[NOTE] <text>"`.

```tcl
formatLabel "buy milk"
# => [NOTE] buy milk
```

## 2. Build a summary line in place

Define the `buildLine` procedure that takes `prefix`, `first`, and `second` arguments, uses `append` to concatenate `<prefix>`, `": "`, `<first>`, `", "`, and `<second>` into a local variable in place, and returns the resulting string.

```tcl
buildLine "tags" "tcl" "variables"
# => tags: tcl, variables
```

## 3. Look up a display preset

Define the `lookupPreset` procedure that takes a `name` argument (`"short"`, `"medium"`, or `"long"`).
Inside the procedure, bind three local preset variables using `const`:

- `preset_short` with value `"1 line"`
- `preset_medium` with value `"5 lines"`
- `preset_long` with value `"20 lines"`

Use 1-argument `set` to look up and return the preset corresponding to `preset_<name>`.

```tcl
lookupPreset "medium"
# => 5 lines
```

## 4. Clean up temporary scratch variables

Define the `clearScratch` procedure that takes a `label` argument.
Inside the procedure:

1. Bind a temporary variable `scratch` to `$label` with `set`.
2. Delete `scratch` with `unset`.
3. Safely run `unset -nocomplain` on both `scratch` (now missing) and an uninitialized variable named `stale_cache`.
4. Return `"cleared: <label>"`.

```tcl
clearScratch "draft-1"
# => cleared: draft-1
```

## Source

### Created by

- @glennj