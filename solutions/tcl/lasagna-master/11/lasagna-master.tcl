# Define each `proc` for Lasagna Master yourself below, keeping the exact
# procedure and parameter names shown (Task 5 inspects parameter names).
#
# Use `proc` with default parameter values (`{param default}`), variadic
# `args`, early `return`, and `info args` / `info default`.

const NOODLES_GRAMS_PER_LAYER 50
const SAUCE_LITERS_PER_LAYER 0.2
const RECIPE_PORTIONS 2.0


# 1. cookingStatus ?remainingTime?
#    Takes an optional remaining time in minutes (defaulting to an unset/sentinel
#    value such as -1) and returns:
#    - "Lasagna is done." when remainingTime is 0
#    - "Not done, please wait." when remainingTime is greater than 0
#    - "You forgot to set the timer." when no argument is given
proc cookingStatus {{remainingTime -1}} {
    if {$remainingTime < 0} {
        return "You forgot to set the timer."
    } elseif {$remainingTime == 0} {
        return "Lasagna is done."
    } else {
        return "Not done, please wait."
    }
}

# 2. preparationTime layerCount ?avgPrepTime?
#    Takes the number of layers and an optional average preparation time per
#    layer in minutes (default 2), and returns the total preparation time.
proc preparationTime {layerCount {avgPrepTime 2}} {
    expr {$layerCount * $avgPrepTime}
}

# 3. quantities ?layer ...?
#    Takes zero or more layer names as variadic `args` and returns a two-element
#    list `{noodlesGrams sauceLiters}` (50 grams per "noodles" layer, 0.2 liters
#    per "sauce" layer).
proc quantities {args} {
    set noodlesGrams 0
    set sauceLiters 0.0
    
    foreach layer $args {
        switch -- $layer {
            noodles {incr noodlesGrams $::NOODLES_GRAMS_PER_LAYER}
            sauce {set sauceLiters [
                expr {$sauceLiters + $::SAUCE_LITERS_PER_LAYER}
            ]}
            default {continue}
        }
    }

    list $noodlesGrams $sauceLiters
}

# 4. scaleRecipe portions ?amount ...?
#    Takes the desired number of portions (based on a 2-portion recipe) and zero
#    or more ingredient amounts as variadic `args`, returning a list of the
#    scaled amounts (or `{}` if portions <= 0 or no amounts are given).
proc scaleRecipe {portions args} {
    if {$portions <= 0 || [llength $args] == 0} {return {}}

    set scaleFactor [expr {$portions / $::RECIPE_PORTIONS}]
    set scaledAmounts [list]
    foreach amount $args {lappend scaledAmounts [expr $amount * $scaleFactor]}

    return $scaledAmounts
}

# 5. optionalParams procName
#    Takes a procedure name and uses `info args` and `info default` to return
#    a list of parameter names in `procName` that have a default value.
proc optionalParams {procName} {
    set defaultValuedParams [list]
    
    foreach param [info args $procName] {
        if {[info default $procName $param _defaultVal]} {
            lappend defaultValuedParams $param
        }
    }
    
    return $defaultValuedParams
}
