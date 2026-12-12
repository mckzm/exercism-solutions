proc findAnagrams {subject candidates} {
    set toSortedChars {{str} {lsort [split $str {}]}}
    
    set lcSubject [string tolower $subject]
    set sorted [apply $toSortedChars $lcSubject]

    set matches [list]
    foreach candidate $candidates {
        set lc [string tolower $candidate]

        if {($lc ne $lcSubject) && ([apply $toSortedChars $lc] eq $sorted) } {
            lappend matches $candidate
        }
    }

    return $matches
}
