proc findAnagrams {subject candidates} {
    set lcSubject [string tolower $subject]
    set sortedChars [lsort [split $lcSubject {}]]

    set matches [list]
    foreach candidate $candidates {
        set lcCandidate [string tolower $candidate]

        if {($lcCandidate ne $lcSubject) && ([lsort [split $lcCandidate {}]] eq $sortedChars) } {
            lappend matches $candidate
        }
    }

    return $matches
}
