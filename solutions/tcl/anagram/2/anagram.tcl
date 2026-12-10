proc findAnagrams {subject candidates} {
    set matches [list]
    set lc [string tolower $subject]
    set len [string length $lc]
    set sortedChars [lsort [split $lc {}]]
    
    foreach candidate $candidates {
        if {[string length $candidate] != $len} {
            continue
        }

        set lcCandidate [string tolower $candidate]

        if {$lcCandidate eq $lc} {
            continue
        }
    
        set sortedCharsCandidate [lsort [split $lcCandidate {}]]
        if {$sortedCharsCandidate eq $sortedChars} {
            lappend matches $candidate
        }
    }

    return $matches
}
