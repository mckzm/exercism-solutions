proc findAnagrams {subject candidates} {
    set sortedChars {{str} {lsort [split $str {}]}}
    
    set lcSubj [string tolower $subject]
    set key [apply $sortedChars $lcSubj]

    set matches [list]
    foreach candidate $candidates {
        set lcCand [string tolower $candidate]

        if {($lcCand ne $lcSubj) && ([apply $sortedChars $lcCand] eq $key) } {
            lappend matches $candidate
        }
    }

    return $matches
}
