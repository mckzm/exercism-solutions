proc findAnagrams {subject candidates} {
    set toSortedChars {{str} {lsort [split $str {}]}}
    
    set lcSubject [string tolower $subject]
    set sorted [apply $toSortedChars $lcSubject]

    set matches [list]
    foreach candidate $candidates {
        set lcCandidate [string tolower $candidate]

        if {($lcCandidate ne $lcSubject) && ([apply $toSortedChars $lcCandidate] eq $sorted) } {
            lappend matches $candidate
        }
    }

    return $matches
}
