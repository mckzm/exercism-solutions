# Implement the procedures for Bird Watcher below.
#
# Practice Tcl loops: `foreach` for iterating over list elements, `for` for
# index ranges and custom steps, `while` with braced conditions, and loop
# control with `break` and `continue`.

# 1. totalBirdCount birdsPerDay
#    Return the total number of birds counted across all days in birdsPerDay.
proc totalBirdCount {birdsPerDay} {
    # sum every element in $birdsPerDay using `foreach`
    set total 0
    foreach dayCount $birdsPerDay {
        incr total $dayCount
    }
    return $total
}

# 2. birdsInWeek birdsPerDay week
#    Return the total number of birds counted during the given 1-based week
#    (7 days per week).
proc birdsInWeek {birdsPerDay week} {
    # sum the 7 daily counts for $week using a `for` loop over that week's index range
    set total 0
    set firstDay [expr {$week * 7 - 6}]
    set lastDay [expr {$week * 7}]
    
    for {set i $firstDay} {$i <= $lastDay} {incr i} {
        incr total [lindex $birdsPerDay $i-1]
    }
    
    return $total
}

# 3. fixBirdCountLog birdsPerDay
#    Increment the bird count on every second day (starting at index 0) by 1
#    and return the updated list.
proc fixBirdCountLog {birdsPerDay} {
    # step by 2 in a `for` loop (`incr i 2`) and update elements with `lset`
    set logLength [llength $birdsPerDay]
    for {set i 0} {$i < $logLength} {incr i 2} {
        if {$i % 2 != 0} then continue
        lset birdsPerDay $i [expr {[lindex $birdsPerDay $i] + 1}]
    }
    return $birdsPerDay
}

# 4. daysToTarget birdsPerDay target
#    Return how many days from the start of the log it takes to reach at least
#    target total birds (0 if target <= 0, or -1 if never reached).
proc daysToTarget {birdsPerDay target} {
    # accumulate daily counts using a `while` loop until reaching $target or the end of the list
    if {$target <= 0} { return 0 }
    
    set total 0
    set days 0
    set logLength [llength $birdsPerDay]
    
    while {$total < $target} {
        if {$days >= $logLength} then break
        incr total [lindex $birdsPerDay $days]
        incr days
    }
    
    expr {$total >= $target ? $days : -1}
}

# 5. busyDayTotal birdsPerDay
#    Return the total birds counted on busy days (5 or more birds) before any
#    camera outage (-1), skipping quiet days (0 to 4 birds).
proc busyDayTotal {birdsPerDay} {
    # iterate with `foreach`, using `break` on -1 and `continue` on counts below 5
    set total 0
    foreach dayCount $birdsPerDay {
        if {$dayCount == -1} then break
        if {$dayCount < 5} then continue
        incr total $dayCount
    }
    return $total
}
