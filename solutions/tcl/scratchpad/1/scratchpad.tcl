# Implement the procedures for Scratchpad below.
#
# Practice working with Tcl variables as untyped bindings: passing variable
# names (`var`) vs. values (`$var`), using 1-argument `set` for indirect
# lookups, modifying variables in place with `append`, removing variables
# with `unset`, and creating read-only bindings with `const`.

# 1. formatLabel text
#    Define a constant `tag` with value "NOTE" using `const`, and return
#    "\[<tag>\] <text>".
proc formatLabel {text} {
    const tag "NOTE"
    return "\[[set tag]] $text"
}

# 2. buildLine prefix first second
#    Concatenate <prefix>, ": ", <first>, ", ", and <second> into a variable
#    using `append`, and return the updated string.
proc buildLine {prefix first second} {
    set line "$prefix: "
    append line "$first, $second"
    return $line
}

# 3. lookupPreset name
#    Define constants `preset_short` ("1 line"), `preset_medium` ("5 lines"),
#    and `preset_long` ("20 lines"), and return the matching preset using
#    1-argument `set`.
proc lookupPreset {name} {
    const preset_short {1 line}
    const preset_medium {5 lines}
    const preset_long {20 lines}
    set "preset_$name"
}

# 4. clearScratch label
#    Bind a temporary variable `scratch` to <label>, delete it with `unset`,
#    then safely clear `scratch` and an uninitialized variable `stale_cache`
#    using `unset -nocomplain`, and return "cleared: <label>".
proc clearScratch {label} {
    set scratch $label
    unset scratch
    unset -nocomplain scratch stale_cache
    return "cleared: $label"
}
