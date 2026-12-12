proc steps {n} {
    if {$n < 1} {
        error "Only positive integers are allowed"
        #return -code error "Only positive integers are allowed"
    }

    set count 0
    while {$n != 1} {
        if  {[expr $n & 1] != 0} {
            set n [expr $n * 3 + 1]
            incr count
        }
        set n [expr $n >> 1]
        incr count
    }

    return $count
}
