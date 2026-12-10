proc findAnagrams {subject candidates} {
    set matches [list]
    set lc [string tolower $subject]
    set len [string length $lc]
    set sorted_chars [lsort [split $lc {}]]
    
    foreach candidate $candidates {
        if {[string length $candidate] != $len} {
            continue
        }

        set lc_candidate [string tolower $candidate]

        if {$lc_candidate eq $lc} {
            continue
        }
    
        set sorted_chars_candidate [lsort [split $lc_candidate {}]]
        if {$sorted_chars_candidate eq $sorted_chars} {
            lappend matches $candidate
        }
    }

    return $matches
}
