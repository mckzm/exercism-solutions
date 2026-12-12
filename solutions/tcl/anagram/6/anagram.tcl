proc findAnagrams {subject candidates} {
    set stringtoSortedChars {{str} {lsort [split $str {}]}}
    
    set lcSubject [string tolower $subject]
    set sortedChars [apply $stringtoSortedChars $lcSubject]
    #set sortedChars [lsort [split $lcSubject {}]]

    set matches [list]
    foreach candidate $candidates {
        set lcCandidate [string tolower $candidate]

        if {($lcCandidate ne $lcSubject) && ([apply $stringtoSortedChars $lcCandidate] eq $sortedChars) } {
            lappend matches $candidate
        }
    }

    return $matches
}
