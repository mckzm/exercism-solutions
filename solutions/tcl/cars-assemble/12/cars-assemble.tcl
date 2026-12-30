# Implement the procedures for Cars, Assemble! below.
#
# Practice Tcl conditionals: `if`/`elseif`/`else`, `switch --` with
# fall-through (`-`), `default`, and `-glob`, and the `?:` ternary operator
# inside `expr`.

const BASE_PRODUCTION_RATE 221

# 1. productionRatePerHour speed
#    Return the working cars produced per hour (as a floating-point number)
#    for the given assembly line speed (0 to 10).
proc productionRatePerHour {speed} {
    # use `if`/`elseif`/`else` to select the success rate for $speed
    # Compute an integer product first to avoid floating-point multiplication
    # inaccuracy. cars-assemble-1.6 may fail otherwise, depending on the order
    # of operations:
    # expr {1.0 * 221 * 0.77 * 10} ;# => 1701.7000000000003
    # expr {1.0 * 221 * 10 * 0.77} ;# => 1701.7
    # Floating-point multiplication and addition in finite precision
    # are not associative, e.g.:
    # <https://docs.nvidia.com/cuda/cuda-programming-guide/05-appendices/mathematical-functions.html#notes-on-host-device-computation-accuracy>
    set successPerCent [if {$speed >= 1 && $speed <= 4} {
        expr 100
    } elseif {$speed >= 5 && $speed <= 8} {
        expr 90
    } elseif {$speed == 9} {
        expr 80
    } elseif {$speed == 10} {
        expr 77
    } else {
        expr 0
    }]

    expr {$successPerCent * $::BASE_PRODUCTION_RATE * $speed * 0.01}
}

# 2. workingItemsPerMinute speed
#    Return the whole number of working cars produced per minute (truncated
#    to an integer) for the given speed.
proc workingItemsPerMinute {speed} {
    # build on productionRatePerHour to count whole cars per minute
    expr {int([productionRatePerHour $speed] / 60)}
}

# 3. speedBand speed
#    Classify the speed into "idle" (0), "low" (1-4), "medium" (5-8),
#    "high" (9-10), or "invalid" for any other value.
proc speedBand {speed} {
    # use `switch -- $speed` with `-` fall-through and `default`
    switch -- $speed {
        0             { string cat {idle} }
        1 - 2 - 3 - 4 { string cat {low} }
        5 - 6 - 7 - 8 { string cat {medium} }
        9 - 10        { string cat {high} }
        default       { string cat {invalid} }
    }
}

# 4. statusLabel workingItems
#    Return "quota met" if workingItems is at least 15, or "below quota"
#    otherwise.
proc statusLabel {workingItems} {
    # use the `?:` ternary operator inside braced `expr {...}`
    expr {$workingItems >= 15 ? {quota met} : {below quota}}
}

# 5. classifyAlert code
#    Classify a diagnostic alert code: "OK_*" -> "normal",
#    "WARN_*" -> "warning", "ERR_*" -> "critical", anything else -> "unknown".
proc classifyAlert {code} {
    # use `switch -glob -- $code`
    switch -glob -- $code {
        OK_*    { string cat {normal} }
        WARN_*  { string cat {warning} }
        ERR_*   { string cat {critical} }
        default { string cat {unknown} }
    }
}
