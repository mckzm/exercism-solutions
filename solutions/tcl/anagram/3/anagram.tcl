proc findAnagrams {subject candidates} {
    set matches [list]
    set lcSubject [string tolower $subject]
    set len [string length $lcSubject]
    set sortedChars [lsort [split $lcSubject {}]]
    
    foreach candidate $candidates {
        if {[string length $candidate] != $len} {
            continue
        }

        set lcCandidate [string tolower $candidate]

        if {$lcCandidate eq $lcSubject} {
            continue
        }
    
        set sortedCharsCandidate [lsort [split $lcCandidate {}]]
        if {$sortedCharsCandidate eq $sortedChars} {
            lappend matches $candidate
        }
    }

    return $matches
}
