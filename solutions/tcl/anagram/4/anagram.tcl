proc findAnagrams {subject candidates} {
    set matches [list]
    set lcSubject [string tolower $subject]
    set sortedChars [lsort [split $lcSubject {}]]
    
    foreach candidate $candidates {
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
