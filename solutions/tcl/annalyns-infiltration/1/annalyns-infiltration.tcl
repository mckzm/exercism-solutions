# Implement the procedures for Annalyn's Infiltration below.
#
# Practice working with Tcl booleans: evaluating logical operators (`!`, `&&`,
# `||`) inside braced `expr {...}` across any Tcl boolean literal (`true`,
# `false`, `1`, `0`, `yes`, `no`, `on`, `off`), returning canonical `1` or `0`,
# and validating untrusted status strings with `string is boolean -strict`.

# 1. canFastAttack knightIsAwake
#    Return 1 if a fast attack can be made (when the knight is sleeping),
#    or 0 otherwise.
proc canFastAttack {knightIsAwake} {
    # negate $knightIsAwake inside a braced `expr`
    expr {!$knightIsAwake}
}

# 2. canSpy knightIsAwake archerIsAwake prisonerIsAwake
#    Return 1 if the group can be spied upon (when at least one person is
#    awake), or 0 otherwise.
proc canSpy {knightIsAwake archerIsAwake prisonerIsAwake} {
    # combine the three boolean values with logical OR in `expr`
    expr {$knightIsAwake || $archerIsAwake || $prisonerIsAwake}
}

# 3. canSignalPrisoner archerIsAwake prisonerIsAwake
#    Return 1 if the prisoner can be signaled (when the prisoner is awake and
#    the archer is sleeping), or 0 otherwise.
proc canSignalPrisoner {archerIsAwake prisonerIsAwake} {
    # combine negation and logical AND in `expr`
    expr {$prisonerIsAwake && !$archerIsAwake}
}

# 4. canFreePrisoner knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent
#    Return 1 if the prisoner can be freed (with the dog when the archer is
#    sleeping, or without the dog when the prisoner is awake and both the
#    knight and archer are sleeping), or 0 otherwise.
proc canFreePrisoner {knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent} {
    # combine both rescue scenarios in `expr` using `!`, `&&`, `||`, and parentheses
    expr {
        !$archerIsAwake
        && ($petDogIsPresent || ($prisonerIsAwake && !$knightIsAwake))
    }
}

# 5. isValidReport knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent
#    Return 1 if all four scout report values are non-empty Tcl boolean
#    literals, or 0 otherwise.
proc isValidReport {knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent} {
    # validate each argument with `string is boolean -strict` and combine with `&&`
    expr {
        [string is boolean -strict $knightIsAwake]
        && [string is boolean -strict $archerIsAwake]
        && [string is boolean -strict $prisonerIsAwake]
        && [string is boolean -strict $petDogIsPresent]
    }
}
