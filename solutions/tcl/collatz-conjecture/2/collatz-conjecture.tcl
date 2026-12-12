proc steps {n} {
    if {$n < 1} {
        return -code error "Only positive integers are allowed"
    }

    set count 0
    while {$n != 1} {
        if  {$n % 2 == 0} {
            set n [expr {$n / 2}]
        } else {
            set n [expr ($n * 3 + 1) / 2]
            incr count
        }
        incr count
    }

    return $count
}
